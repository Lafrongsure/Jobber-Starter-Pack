import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../shared/widgets/emoji_icon.dart';
import '../../../core/i18n/app_language.dart';
import 'package:image_picker/image_picker.dart';
import 'package:printing/printing.dart';

import '../../../core/storage/app_storage.dart';
import '../domain/resume_data.dart';
import '../domain/resume_pdf.dart';
import '../domain/resume_samples.dart';
import 'resume_preview_page.dart';

class _EntryForm {
  final title = TextEditingController();
  final organization = TextEditingController();
  final period = TextEditingController();
  final details = TextEditingController();
  final link = TextEditingController();

  _EntryForm([ResumeEntry? entry]) {
    if (entry != null) {
      title.text = entry.title;
      organization.text = entry.organization;
      period.text = entry.period;
      details.text = entry.details;
      link.text = entry.link;
    }
  }

  ResumeEntry toEntry() => ResumeEntry(
        title: title.text,
        organization: organization.text,
        period: period.text,
        details: details.text,
        link: link.text.trim(),
      );

  void dispose() {
    for (final c in [title, organization, period, details, link]) {
      c.dispose();
    }
  }
}

/// คำแนะนำการกรอก (ไทย, อังกฤษ)
typedef _Tip = (String, String);

/// ข้อความช่วยกรอกของแต่ละหมวด
class _SectionInfo {
  final String title;
  final String titleHint;
  final String organizationHint;
  final String periodHint;
  final String detailsHint;
  final _Tip titleTip;
  final _Tip organizationTip;
  final _Tip periodTip;

  /// มีช่องลิงก์ไหม (การศึกษาไม่ต้องมี)
  final bool hasLink;
  final String linkHint;

  const _SectionInfo(
    this.title,
    this.titleHint,
    this.organizationHint,
    this.periodHint,
    this.detailsHint, {
    required this.titleTip,
    required this.organizationTip,
    required this.periodTip,
    this.hasLink = true,
    this.linkHint = '',
  });
}

const _detailsTip = (
  '1 บรรทัด = 1 ข้อ กด Enter เพื่อขึ้นข้อใหม่ ไม่ต้องพิมพ์ • หรือ - เอง',
  'One line = one bullet. Press Enter for the next. No need to type • or -.',
);

const _educationInfo = _SectionInfo(
  'Education',
  'B.Sc. Computer Science',
  'Thammasat University',
  '2022 – 2026',
  'GPA 3.45\nRelevant courses: Data Structures, Operating Systems',
  titleTip: ('ชื่อปริญญาและสาขาเป็นภาษาอังกฤษ', 'Degree and major'),
  organizationTip: ('ชื่อมหาวิทยาลัยหรือโรงเรียน', 'University or school'),
  periodTip: ('ปีที่เข้า – ปีที่จบ ถ้ายังไม่จบใส่ Expected 2026', 'Start – end year. Not finished yet? Write Expected 2026'),
  hasLink: false,
);
const _experienceInfo = _SectionInfo(
  'Experience / Internship',
  'Software Engineer Intern',
  'Company name',
  'Jun – Aug 2025',
  'Built a dashboard used by 50+ staff\nReduced report time by 30%',
  titleTip: ('ชื่อตำแหน่ง เช่น ฝึกงาน สหกิจ หรืองานพาร์ตไทม์', 'Your role, including internships and part-time work'),
  organizationTip: ('ชื่อบริษัทหรือองค์กร', 'Company or organization'),
  periodTip: ('เดือน ปี ที่เริ่ม – จบ ถ้ายังทำอยู่ใส่ Present เช่น Jun 2025 – Present', 'Start – end month and year, or Present if ongoing'),
  linkHint: 'company.com',
);
const _projectInfo = _SectionInfo(
  'Projects',
  'Jobber Starter Pack',
  'Flutter, Node.js',
  '2026',
  'App helping Thai new graduates with tax, labor rights and work emails\n15+ unit tests, deployed backend',
  titleTip: ('ชื่อโปรเจกต์ ทั้งงานส่วนตัว งานวิชา หรือแข่งขัน', 'Project name: personal, coursework or competition'),
  organizationTip: ('เครื่องมือหรือภาษาที่ใช้ หรือชื่อวิชา/ทีม', 'Tools or languages used, or the course or team'),
  periodTip: ('ปีที่ทำ หรือช่วงเดือน', 'Year, or months'),
  linkHint: 'github.com/you/project',
);

class ResumePage extends StatefulWidget {
  const ResumePage({super.key});

  @override
  State<ResumePage> createState() => _ResumePageState();
}

class _ResumePageState extends State<ResumePage> {
  final fullName = TextEditingController();
  final headline = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final location = TextEditingController();
  final links = TextEditingController();
  final summary = TextEditingController();
  final skills = TextEditingController();
  final languages = TextEditingController();

  late List<_EntryForm> education;
  late List<_EntryForm> experience;
  late List<_EntryForm> projects;

  ResumeTemplate template = ResumeTemplate.classic;
  ResumeColor color = ResumeColor.indigo;

  /// รูปถ่าย base64 (ว่าง = ไม่ใส่)
  String photo = '';
  bool busy = false;

  /// บันทึกอัตโนมัติ: รอให้หยุดพิมพ์สักครู่แล้วค่อยบันทึก ไม่บันทึกทุกตัวอักษร
  Timer? _autosave;
  bool _dirty = false;

  void _scheduleSave() {
    _dirty = true;
    _autosave?.cancel();
    _autosave = Timer(const Duration(milliseconds: 800), _saveNow);
  }

  void _saveNow() {
    _autosave?.cancel();
    if (!_dirty) return;
    _dirty = false;
    AppStorage.saveResume(data);
  }

  /// แก้แบบ สี รูป หรือเพิ่ม/ลบรายการ ก็บันทึกให้ด้วย
  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    _scheduleSave();
  }

  List<TextEditingController> get _fields => [
        fullName,
        headline,
        email,
        phone,
        location,
        links,
        summary,
        skills,
        languages,
      ];

  @override
  void initState() {
    super.initState();

    final saved = AppStorage.resume;

    if (saved != null) {
      fullName.text = saved.fullName;
      headline.text = saved.headline;
      email.text = saved.email;
      phone.text = saved.phone;
      location.text = saved.location;
      links.text = saved.links;
      summary.text = saved.summary;
      skills.text = saved.skills;
      languages.text = saved.languages;
      template = saved.template;
      color = saved.color;
      photo = saved.photo;
    }

    List<_EntryForm> forms(List<ResumeEntry>? entries) {
      if (entries == null || entries.isEmpty) return [_EntryForm()];
      return entries.map(_EntryForm.new).toList();
    }

    education = forms(saved?.education);
    experience = forms(saved?.experience);
    projects = forms(saved?.projects);
  }

  /// ฟอร์มมีข้อมูลอยู่แล้วหรือยัง (ใช้ถามก่อนแทนที่ด้วยตัวอย่าง)
  bool get _hasContent =>
      _fields.any((c) => c.text.trim().isNotEmpty) ||
      [...education, ...experience, ...projects]
          .any((form) => !form.toEntry().isEmpty);

  void _fill(ResumeData resume) {
    fullName.text = resume.fullName;
    headline.text = resume.headline;
    email.text = resume.email;
    phone.text = resume.phone;
    location.text = resume.location;
    links.text = resume.links;
    summary.text = resume.summary;
    skills.text = resume.skills;
    languages.text = resume.languages;

    List<_EntryForm> replace(List<_EntryForm> old, List<ResumeEntry> entries) {
      for (final form in old) {
        form.dispose();
      }
      return entries.isEmpty
          ? [_EntryForm()]
          : entries.map(_EntryForm.new).toList();
    }

    setState(() {
      template = resume.template;
      color = resume.color;
      // ตัวอย่างไม่มีรูป: เก็บรูปเดิมของผู้ใช้ไว้
      if (resume.hasPhoto) photo = resume.photo;
      education = replace(education, resume.education);
      experience = replace(experience, resume.experience);
      projects = replace(projects, resume.projects);
    });
  }

  /// เปิดดูตัวอย่างในแอป กด "ใช้เป็นแบบ" แล้วใส่ลงฟอร์ม
  /// เปิดดูตัวอย่างในแอป สลับแบบ/สีได้ในหน้านั้น กด "ใช้เป็นแบบ" แล้วใส่ลงฟอร์ม
  Future<void> _previewSample(ResumeSample sample) async {
    final chosen = await Navigator.of(context).push<ResumeData>(
      MaterialPageRoute(
        builder: (context) => ResumePreviewPage(
          data: sample.data,
          title: context.tr(sample.field, sample.fieldEn),
          fileName: 'Sample_Resume.pdf',
          useLabel: context.tr('ใช้เป็นแบบ แล้วแก้เป็นของฉัน', 'Use this as my starting point'),
        ),
      ),
    );

    if (chosen != null) await _useSample(sample, chosen);
  }

  Future<void> _useSample(ResumeSample sample, [ResumeData? chosen]) async {
    if (_hasContent) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.tr('แทนที่ข้อมูลที่กรอกไว้?', 'Replace what you entered?')),
          content: Text(context.tr(
            'ข้อมูลในฟอร์มตอนนี้จะถูกแทนที่ด้วยตัวอย่าง (ข้อมูลที่บันทึกไว้แล้วยังอยู่ จนกว่าจะกดบันทึก)',
            'The form will be replaced by the sample. Your saved resume stays until you press save.',
          )),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(context.tr('ยกเลิก', 'Cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(context.tr('ใช้ตัวอย่าง', 'Use sample')),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    _fill(chosen ?? sample.data);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr(
            'ใส่ตัวอย่างแล้ว แก้เป็นข้อมูลของตัวเองได้เลย',
            'Sample loaded. Now replace it with your own details.',
          )),
        ),
      );
    }
  }

  Future<void> _pickPhoto() async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 80,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      final isJpeg = bytes.length > 2 && bytes[0] == 0xFF && bytes[1] == 0xD8;
      final isPng = bytes.length > 4 &&
          bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47;

      if (!isJpeg && !isPng) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.tr(
                'รองรับเฉพาะรูป JPG หรือ PNG (รูป HEIC จาก iPhone ให้แปลงก่อน)',
                'Only JPG or PNG photos are supported (convert iPhone HEIC photos first)',
              )),
            ),
          );
        }
        return;
      }

      setState(() => photo = base64Encode(bytes));
    } catch (error) {
      debugPrint('Pick photo error: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.tr('เลือกรูปไม่สำเร็จ', 'Could not load the photo'))),
        );
      }
    }
  }

  Widget _photoPicker(BuildContext context) {
    final bytes = photo.isEmpty ? null : base64Decode(photo);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundImage: bytes == null ? null : MemoryImage(bytes),
            child: bytes == null ? const Icon(Icons.person_outline, size: 36) : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _pickPhoto,
                      icon: const Icon(Icons.add_a_photo_outlined),
                      label: Text(bytes == null
                          ? context.tr('ใส่รูป', 'Add photo')
                          : context.tr('เปลี่ยนรูป', 'Change photo')),
                    ),
                    if (bytes != null)
                      TextButton(
                        onPressed: () => setState(() => photo = ''),
                        child: Text(context.tr('ลบรูป', 'Remove')),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  context.tr(
                    'ไม่บังคับ บริษัทไทยหลายที่อยากเห็นรูป บริษัทต่างชาติส่วนใหญ่ไม่ต้องการ ใช้รูปหน้าตรง พื้นหลังเรียบ',
                    'Optional. Many Thai companies expect a photo; most international ones do not. Use a clear, plain-background headshot.',
                  ),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSamples() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(
              context.tr('เรซูเม่ตัวอย่างเด็กจบใหม่', 'Sample new-grad resumes'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              context.tr(
                'บุคคลสมมติ ดูวิธีเขียนแต่ละส่วน: ขึ้นต้นด้วยคำกริยา ใส่ตัวเลขผลลัพธ์ ยาวไม่เกิน 1 หน้า',
                'Fictional people. Notice how each bullet starts with a verb, shows a number, and fits on one page.',
              ),
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            for (final sample in resumeSamples)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr(sample.field, sample.fieldEn),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text('${sample.data.fullName} · ${sample.data.headline}'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.pop(sheetContext);
                              _previewSample(sample);
                            },
                            icon: const Icon(Icons.picture_as_pdf_outlined),
                            label: Text(context.tr('ดู PDF', 'View PDF')),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () {
                              Navigator.pop(sheetContext);
                              _useSample(sample);
                            },
                            icon: const Icon(Icons.edit_note),
                            label: Text(context.tr('ใช้เป็นแบบ', 'Use as a start')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // ออกจากหน้าก่อนครบเวลา: บันทึกที่ค้างไว้ก่อนปิดช่องกรอก
    _saveNow();
    for (final c in _fields) {
      c.dispose();
    }
    for (final form in [...education, ...experience, ...projects]) {
      form.dispose();
    }
    super.dispose();
  }

  ResumeData get data => ResumeData(
        fullName: fullName.text.trim(),
        headline: headline.text.trim(),
        email: email.text.trim(),
        phone: phone.text.trim(),
        location: location.text.trim(),
        links: links.text.trim(),
        summary: summary.text.trim(),
        education: education.map((f) => f.toEntry()).toList(),
        experience: experience.map((f) => f.toEntry()).toList(),
        projects: projects.map((f) => f.toEntry()).toList(),
        skills: skills.text,
        languages: languages.text.trim(),
        template: template,
        color: color,
        photo: photo,
      );

  Future<void> save({bool showMessage = true}) async {
    await AppStorage.saveResume(data);

    if (!mounted || !showMessage) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('บันทึกเรซูเม่แล้ว', 'Resume saved'))),
    );
  }

  /// ตรวจก่อนสร้าง PDF คืนค่า null ถ้าพร้อม
  String? _validate(ResumeData resume) {
    if (resume.fullName.isEmpty) {
      return context.tr('กรุณากรอกชื่อ-นามสกุล (ภาษาอังกฤษ) ก่อน', 'Please enter your full name (in English) first');
    }
    if (resume.hasNonLatinText) {
      return context.tr('เรซูเม่นี้รองรับเฉพาะภาษาอังกฤษ กรุณาแก้ช่องที่มีภาษาไทยก่อน', 'This resume supports English only. Please remove Thai text first.');
    }
    return null;
  }

  Future<void> exportPdf({required bool share}) async {
    final resume = data;
    final error = _validate(resume);

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => busy = true);

    try {
      await save(showMessage: false);

      final fileName =
          'Resume_${resume.fullName.replaceAll(RegExp(r'\s+'), '_')}.pdf';

      if (share) {
        final bytes = await ResumePdf.build(resume);
        await Printing.sharePdf(bytes: bytes, filename: fileName);
      } else if (mounted) {
        // ดูในแอป มีปุ่มพิมพ์/ดาวน์โหลด/แชร์ในหน้านั้น
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => ResumePreviewPage(
              data: resume,
              title: context.tr('เรซูเม่ของฉัน', 'My resume'),
              fileName: fileName,
            ),
          ),
        );
      }
    } catch (error) {
      debugPrint('Resume PDF error: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.tr('สร้าง PDF ไม่สำเร็จ ลองใหม่อีกครั้ง', 'Could not create the PDF. Please try again.'))),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('สร้างเรซูเม่', 'Resume builder')),
        centerTitle: true,
        actions: [
          TextButton.icon(
            onPressed: _showSamples,
            icon: const Icon(Icons.lightbulb_outline),
            label: Text(context.tr('ตัวอย่าง', 'Samples')),
          ),
          IconButton(
            tooltip: context.tr('บันทึก', 'Save'),
            onPressed: () => save(),
            icon: const Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.tr('กรอกเป็นภาษาอังกฤษ บริษัทส่วนใหญ่รับเรซูเม่ภาษาอังกฤษ '
            'ข้อมูลบันทึกไว้ในเครื่อง กลับมาแก้ได้ตลอด', 'Write in English, as most companies expect an English resume. It is saved on this device, so you can come back and edit it anytime.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('ยังไม่รู้จะเขียนยังไง?', 'Not sure what to write?'),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.tr(
                      'กดดูเรซูเม่ตัวอย่างของเด็กจบใหม่ ชอบแบบไหนกดใช้เป็นแบบแล้วแก้เป็นของตัวเองได้เลย',
                      'Tap to see a sample new-grad resume. Like one? Use it as your starting point.',
                    ),
                    style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final sample in resumeSamples)
                        ActionChip(
                          avatar: EmojiIcon(sample.emoji, size: 18, boxed: false),
                          label: Text(context.tr(sample.field, sample.fieldEn)),
                          onPressed: () => _previewSample(sample),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('เลือกแบบ', 'Choose a layout'),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // รูปย่อแต่ละแบบ เปลี่ยนสีตามที่เลือก เห็นความต่างทันที
          Row(
            children: [
              for (final t in ResumeTemplate.values) ...[
                Expanded(
                  child: _TemplateThumb(
                    template: t,
                    color: Color(color.argb),
                    selected: t == template,
                    onTap: () => setState(() => template = t),
                  ),
                ),
                if (t != ResumeTemplate.values.last) const SizedBox(width: 10),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            switch (template) {
              ResumeTemplate.classic => context.tr(
                  'เรียบที่สุด ชื่ออยู่กลาง ตัวหนังสือบนพื้นขาว ระบบคัดเรซูเม่อ่านง่าย เหมาะกับบัญชี การเงิน ราชการ',
                  'Simplest: centered name, text on white. Easy for screening software. Good for finance or government.'),
              ResumeTemplate.modern => context.tr(
                  'แถบสีด้านซ้ายใส่ช่องทางติดต่อและทักษะ เนื้อหาหลักด้านขวา ดูทันสมัย เหมาะกับไอที ดีไซน์',
                  'Colored left sidebar for contact and skills, main content on the right. Good for tech or design.'),
              ResumeTemplate.banner => context.tr(
                  'แถบสีเต็มด้านบน ชื่อตัวขาวเด่น ทักษะเป็นป้ายสี เหมาะกับการตลาด ธุรกิจ วิศวกรรม',
                  'Full-width color band at the top with your name in white, skills as tags. Good for marketing, business, engineering.'),
            },
            style: TextStyle(
              fontSize: 13,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.tr('สี', 'Color'),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final option in ResumeColor.values)
                Tooltip(
                  message: context.tr(option.label, option.labelEn),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() => color = option),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Color(option.argb),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: option == color
                              ? Theme.of(context).colorScheme.onSurface
                              : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: option == color
                          ? const Icon(Icons.check, color: Colors.white, size: 20)
                          : null,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => ResumePreviewPage(
                  data: resumeSamples.first.data.withLook(template, color),
                  title: '${template.label} · ${context.tr(color.label, color.labelEn)}',
                  fileName: 'Resume_${template.label}.pdf',
                ),
              ),
            ),
            icon: const Icon(Icons.visibility_outlined),
            label: Text(context.tr(
              'ดูหน้าตาแบบ ${template.label} สีนี้ (ใช้ข้อมูลตัวอย่าง)',
              'See ${template.label} in this color (sample content)',
            )),
          ),
          _heading('About you'),
          _photoPicker(context),
          _FormGuide(),
          _text(fullName, 'Full name', 'Somchai Jaidee',
              tip: ('ชื่อ-นามสกุลภาษาอังกฤษตามบัตรประชาชน', 'Your full name as on your ID')),
          _text(headline, 'Job title / headline', 'Junior Flutter Developer',
              tip: ('ตำแหน่งที่จะสมัคร บรรทัดเดียว', 'The role you are applying for, one line'),
              help: FieldHelp.resumeHeadline),
          _text(email, 'Email', 'somchai.j@gmail.com',
              keyboard: TextInputType.emailAddress,
              tip: ('อีเมลชื่อจริง ไม่ใช้อีเมลมหาวิทยาลัยที่จะถูกปิด', 'A personal email with your name, not a university one')),
          _text(phone, 'Phone', '081-234-5678',
              keyboard: TextInputType.phone,
              tip: ('เช่น 081-234-5678 สมัครบริษัทต่างชาติใช้ +66 81 234 5678', 'e.g. 081-234-5678, or +66 81 234 5678 for overseas')),
          _text(location, 'Location', 'Bangkok, Thailand',
              tip: ('แค่จังหวัดกับประเทศ ไม่ต้องใส่บ้านเลขที่', 'City and country only, no street address')),
          _text(
            links,
            'Links (1 per line)',
            'linkedin.com/in/...\ngithub.com/...',
            lines: 2,
            keyboard: TextInputType.multiline,
            tip: ('1 ลิงก์ต่อ 1 บรรทัด กด Enter เพื่อขึ้นบรรทัดใหม่', 'One link per line. Press Enter for a new line.'),
            help: FieldHelp.resumeLinks,
          ),
          _text(
            summary,
            'Summary (2–3 sentences)',
            'Computer Science graduate who enjoys building apps that solve real problems...',
            lines: 3,
            tip: ('พิมพ์ต่อกันเป็นย่อหน้าเดียว ไม่ต้องกด Enter', 'One paragraph. No need to press Enter.'),
            help: FieldHelp.resumeSummary,
          ),
          ..._entrySection(_experienceInfo, experience),
          ..._entrySection(_projectInfo, projects),
          ..._entrySection(_educationInfo, education),
          _heading('Skills'),
          _text(skills, 'Skills (comma separated)', 'Flutter, Dart, Python, SQL, Git',
              tip: ('คั่นด้วยจุลภาค (,) พิมพ์บรรทัดเดียว ไม่ต้องขึ้นบรรทัดใหม่', 'Separate with commas on one line'),
              help: FieldHelp.resumeSkills),
          _text(languages, 'Languages', 'Thai (Native), English (Intermediate)',
              tip: ('ภาษา (ระดับ) คั่นด้วยจุลภาค ระดับ: Native, Fluent, Intermediate, Basic', 'Language (level), separated by commas')),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: busy ? null : () => exportPdf(share: false),
            icon: busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.picture_as_pdf),
            label: Text(context.tr('ดูเรซูเม่ของฉัน / บันทึกเป็น PDF', 'Preview my resume / save as PDF')),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: busy ? null : () => exportPdf(share: true),
            icon: const Icon(Icons.share),
            label: Text(context.tr('แชร์ไฟล์ PDF', 'Share PDF')),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _heading(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _text(
    TextEditingController controller,
    String label,
    String hint, {
    int lines = 1,
    _Tip? tip,
    FieldHelp? help,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        onChanged: (_) => _scheduleSave(),
        minLines: lines,
        maxLines: lines == 1 ? 1 : null,
        keyboardType: keyboard ?? (lines > 1 ? TextInputType.multiline : null),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          helperText: tip == null ? null : context.tr(tip.$1, tip.$2),
          helperMaxLines: 3,
          suffixIcon: help == null ? null : FieldHelpButton(help),
          border: const OutlineInputBorder(),
          alignLabelWithHint: lines > 1,
        ),
      ),
    );
  }

  List<Widget> _entrySection(_SectionInfo info, List<_EntryForm> forms) {
    return [
      _heading(info.title),
      for (var i = 0; i < forms.length; i++)
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Column(
              children: [
                _text(forms[i].title, 'Title', info.titleHint, tip: info.titleTip),
                _text(forms[i].organization, 'Organization', info.organizationHint, tip: info.organizationTip),
                _text(forms[i].period, 'Period', info.periodHint, tip: info.periodTip),
                _text(
                  forms[i].details,
                  'Details (1 bullet per line)',
                  info.detailsHint,
                  lines: 3,
                  tip: _detailsTip,
                  help: FieldHelp.resumeDetails,
                ),
                if (info.hasLink)
                  _text(
                    forms[i].link,
                    'Link (optional)',
                    info.linkHint,
                    keyboard: TextInputType.url,
                    tip: (
                      'ไม่ใส่ก็ได้ ใส่แล้ว HR กดเปิดจาก PDF ได้ ไม่ต้องพิมพ์ https://',
                      'Optional. Clickable in the PDF. No need for https://',
                    ),
                  ),
                if (forms.length > 1)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () {
                        setState(() => forms.removeAt(i).dispose());
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: Text(context.tr('ลบ', 'Remove')),
                    ),
                  ),
              ],
            ),
          ),
        ),
      TextButton.icon(
        onPressed: () => setState(() => forms.add(_EntryForm())),
        icon: const Icon(Icons.add),
        label: Text(context.tr('เพิ่ม', 'Add')),
      ),
    ];
  }
}

/// รูปย่อหน้าตาของแต่ละแบบ (วาดด้วยกล่องสี ไม่ต้องสร้าง PDF)
class _TemplateThumb extends StatelessWidget {
  final ResumeTemplate template;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _TemplateThumb({
    required this.template,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  Widget _line(double widthFactor, {Color? tone, double height = 4}) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        height: height,
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: tone ?? Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _body() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _line(0.45, tone: color, height: 3),
        _line(0.95),
        _line(0.85),
        const SizedBox(height: 3),
        _line(0.45, tone: color, height: 3),
        _line(0.9),
        _line(0.7),
      ],
    );
  }

  Widget _page() {
    switch (template) {
      case ResumeTemplate.classic:
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Center(child: FractionallySizedBox(widthFactor: 0.6, child: _line(1, tone: color, height: 7))),
              Center(child: FractionallySizedBox(widthFactor: 0.75, child: _line(1))),
              Container(height: 2, color: color, margin: const EdgeInsets.only(bottom: 6)),
              _body(),
            ],
          ),
        );
      case ResumeTemplate.modern:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 26,
              color: color,
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
              child: Column(
                children: [
                  for (var i = 0; i < 6; i++)
                    _line(1, tone: Colors.white.withValues(alpha: 0.7), height: 3),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _line(0.8, tone: Colors.black87, height: 7),
                    _line(0.5, tone: color, height: 3),
                    const SizedBox(height: 3),
                    _body(),
                  ],
                ),
              ),
            ),
          ],
        );
      case ResumeTemplate.banner:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 34,
              color: color,
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line(0.6, tone: Colors.white, height: 7),
                  _line(0.4, tone: Colors.white.withValues(alpha: 0.7), height: 3),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: _body(),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 0.72,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected ? scheme.primary : scheme.outlineVariant,
                  width: selected ? 3 : 1,
                ),
              ),
              child: _page(),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (selected)
                Icon(Icons.check_circle, size: 16, color: scheme.primary),
              if (selected) const SizedBox(width: 4),
              Flexible(
                child: Text(
                  template.label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// กล่องสรุปวิธีกรอกเรซูเม่ ก่อนเริ่มช่องแรก
class _FormGuide extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final points = [
      context.tr('กรอกเป็น**ภาษาอังกฤษ**ทั้งหมด (ไฟล์ PDF แสดงภาษาไทยไม่ได้)', 'Write everything in **English**.'),
      context.tr('ช่องไหนไม่มีข้อมูล**เว้นว่างได้** จะไม่ขึ้นในเรซูเม่', 'Leave a field **blank** and it will not appear.'),
      context.tr('ช่องที่มีหลายบรรทัด กด **Enter** เพื่อขึ้นข้อใหม่ ช่องอื่นพิมพ์บรรทัดเดียว', 'In multi-line fields, press **Enter** for a new line or bullet.'),
      context.tr('กด ⓘ ท้ายช่องเพื่อดูตัวอย่างและวิธีเขียน', 'Tap ⓘ at the end of a field for examples.'),
      context.tr('แอป**บันทึกให้อัตโนมัติ**ระหว่างพิมพ์ ออกจากหน้านี้แล้วกลับมาแก้ต่อได้', 'Your resume is **saved automatically** as you type, so you can leave and come back.'),
    ];

    return Card(
      color: scheme.secondaryContainer,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.edit_note, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  context.tr('วิธีกรอก', 'How to fill this in'),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final point in points)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  '),
                    Expanded(child: _boldText(point)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// ตัวหนาแบบง่าย: **ข้อความ**
  Widget _boldText(String text) {
    final parts = text.split('**');
    return Text.rich(
      TextSpan(children: [
        for (var i = 0; i < parts.length; i++)
          TextSpan(
            text: parts[i],
            style: i.isOdd ? const TextStyle(fontWeight: FontWeight.bold) : null,
          ),
      ]),
      style: const TextStyle(height: 1.5),
    );
  }
}
