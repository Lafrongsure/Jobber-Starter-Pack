import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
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

  _EntryForm([ResumeEntry? entry]) {
    if (entry != null) {
      title.text = entry.title;
      organization.text = entry.organization;
      period.text = entry.period;
      details.text = entry.details;
    }
  }

  ResumeEntry toEntry() => ResumeEntry(
        title: title.text,
        organization: organization.text,
        period: period.text,
        details: details.text,
      );

  void dispose() {
    for (final c in [title, organization, period, details]) {
      c.dispose();
    }
  }
}

/// ข้อความช่วยกรอกของแต่ละหมวด
class _SectionInfo {
  final String title;
  final String titleHint;
  final String organizationHint;
  final String periodHint;
  final String detailsHint;

  const _SectionInfo(
    this.title,
    this.titleHint,
    this.organizationHint,
    this.periodHint,
    this.detailsHint,
  );
}

const _educationInfo = _SectionInfo(
  '🎓 Education',
  'B.Sc. Computer Science',
  'Thammasat University',
  '2022 – 2026',
  'GPA 3.45\nRelevant courses: Data Structures, Operating Systems',
);
const _experienceInfo = _SectionInfo(
  '💼 Experience / Internship',
  'Software Engineer Intern',
  'Company name',
  'Jun – Aug 2025',
  'Built a dashboard used by 50+ staff\nReduced report time by 30%',
);
const _projectInfo = _SectionInfo(
  '🛠️ Projects',
  'Jobber Starter Pack',
  'Flutter, Node.js',
  '2026',
  'App helping Thai new graduates with tax, labor rights and work emails\n15+ unit tests, deployed backend',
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
  bool busy = false;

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
      education = replace(education, resume.education);
      experience = replace(experience, resume.experience);
      projects = replace(projects, resume.projects);
    });
  }

  /// เปิดดูตัวอย่างในแอป กด "ใช้เป็นแบบ" แล้วใส่ลงฟอร์ม
  Future<void> _previewSample(ResumeSample sample) async {
    final use = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => ResumePreviewPage(
          data: sample.data,
          title: '${sample.emoji} ${context.tr(sample.field, sample.fieldEn)}',
          fileName: 'Sample_Resume.pdf',
          useLabel: context.tr('ใช้เป็นแบบ แล้วแก้เป็นของฉัน', 'Use this as my starting point'),
        ),
      ),
    );

    if (use == true) await _useSample(sample);
  }

  Future<void> _useSample(ResumeSample sample) async {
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

    _fill(sample.data);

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
                        '${sample.emoji} ${context.tr(sample.field, sample.fieldEn)}',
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
      );

  Future<void> save({bool showMessage = true}) async {
    await AppStorage.saveResume(data);

    if (!mounted || !showMessage) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('บันทึกเรซูเม่แล้ว ✅')),
    );
  }

  /// ตรวจก่อนสร้าง PDF คืนค่า null ถ้าพร้อม
  String? _validate(ResumeData resume) {
    if (resume.fullName.isEmpty) {
      return 'กรุณากรอกชื่อ-นามสกุล (ภาษาอังกฤษ) ก่อนค่ะ';
    }
    if (resume.hasNonLatinText) {
      return 'เรซูเม่นี้รองรับเฉพาะภาษาอังกฤษ กรุณาแก้ช่องที่มีภาษาไทยก่อนค่ะ';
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
          const SnackBar(content: Text('สร้าง PDF ไม่สำเร็จ ลองใหม่อีกครั้งค่ะ')),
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
            tooltip: 'บันทึก',
            onPressed: () => save(),
            icon: const Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'กรอกเป็นภาษาอังกฤษ บริษัทส่วนใหญ่รับเรซูเม่ภาษาอังกฤษ '
            'ข้อมูลบันทึกไว้ในเครื่อง กลับมาแก้ได้ตลอด',
            style: TextStyle(color: Colors.grey.shade600),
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
                    context.tr('💡 ยังไม่รู้จะเขียนยังไง?', '💡 Not sure what to write?'),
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
                          avatar: Text(sample.emoji),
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
          const Text(
            'เลือกแบบ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SegmentedButton<ResumeTemplate>(
            segments: [
              for (final t in ResumeTemplate.values)
                ButtonSegment(value: t, label: Text(t.label)),
            ],
            selected: {template},
            onSelectionChanged: (s) => setState(() => template = s.first),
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
          _heading('👤 About you'),
          _text(fullName, 'Full name', 'Somchai Jaidee'),
          _text(headline, 'Job title / headline', 'Junior Flutter Developer'),
          _text(email, 'Email', 'somchai.j@gmail.com'),
          _text(phone, 'Phone', '08x-xxx-xxxx'),
          _text(location, 'Location', 'Bangkok, Thailand'),
          _text(
            links,
            'Links (1 per line)',
            'linkedin.com/in/...\ngithub.com/...',
            lines: 2,
          ),
          _text(
            summary,
            'Summary (2–3 sentences)',
            'Computer Science graduate who enjoys building apps that solve real problems...',
            lines: 3,
          ),
          ..._entrySection(_experienceInfo, experience),
          ..._entrySection(_projectInfo, projects),
          ..._entrySection(_educationInfo, education),
          _heading('⚡ Skills'),
          _text(skills, 'Skills (comma separated)', 'Flutter, Dart, Python, SQL, Git'),
          _text(languages, 'Languages', 'Thai (Native), English (Intermediate)'),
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
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        minLines: lines,
        maxLines: lines == 1 ? 1 : null,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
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
                _text(forms[i].title, 'Title', info.titleHint),
                _text(forms[i].organization, 'Organization', info.organizationHint),
                _text(forms[i].period, 'Period', info.periodHint),
                _text(
                  forms[i].details,
                  'Details (1 bullet per line)',
                  info.detailsHint,
                  lines: 3,
                ),
                if (forms.length > 1)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () {
                        setState(() => forms.removeAt(i).dispose());
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('ลบ'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      TextButton.icon(
        onPressed: () => setState(() => forms.add(_EntryForm())),
        icon: const Icon(Icons.add),
        label: const Text('เพิ่ม'),
      ),
    ];
  }
}
