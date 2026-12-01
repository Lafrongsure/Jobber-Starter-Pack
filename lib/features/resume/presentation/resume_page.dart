import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import 'package:printing/printing.dart';

import '../../../core/storage/app_storage.dart';
import '../domain/resume_data.dart';
import '../domain/resume_pdf.dart';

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
    }

    List<_EntryForm> forms(List<ResumeEntry>? entries) {
      if (entries == null || entries.isEmpty) return [_EntryForm()];
      return entries.map(_EntryForm.new).toList();
    }

    education = forms(saved?.education);
    experience = forms(saved?.experience);
    projects = forms(saved?.projects);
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
      } else {
        await Printing.layoutPdf(
          name: fileName,
          onLayout: (_) => ResumePdf.build(resume),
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
          const SizedBox(height: 16),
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
            label: Text(context.tr('ดูตัวอย่าง / บันทึกเป็น PDF', 'Preview / save as PDF')),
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
