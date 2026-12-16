import 'dart:convert';
import 'dart:typed_data';

/// 1 รายการในเรซูเม่ เช่น การศึกษา ประสบการณ์ หรือโปรเจกต์
class ResumeEntry {
  final String title;
  final String organization;
  final String period;

  /// รายละเอียด 1 บรรทัด = 1 bullet
  final String details;

  /// ลิงก์ของงานนี้ เช่น GitHub หรือเว็บที่เปิดใช้ได้ (กดได้ใน PDF)
  final String link;

  const ResumeEntry({
    this.title = '',
    this.organization = '',
    this.period = '',
    this.details = '',
    this.link = '',
  });

  bool get isEmpty =>
      title.trim().isEmpty &&
      organization.trim().isEmpty &&
      details.trim().isEmpty;

  List<String> get bullets => details
      .split('\n')
      .map((line) => line.trim().replaceFirst(RegExp(r'^[-•*]\s*'), ''))
      .where((line) => line.isNotEmpty)
      .toList();

  Map<String, dynamic> toJson() => {
        'title': title,
        'organization': organization,
        'period': period,
        'details': details,
        'link': link,
      };

  factory ResumeEntry.fromJson(Map<String, dynamic> json) {
    return ResumeEntry(
      title: json['title'] as String? ?? '',
      organization: json['organization'] as String? ?? '',
      period: json['period'] as String? ?? '',
      details: json['details'] as String? ?? '',
      link: json['link'] as String? ?? '',
    );
  }
}

enum ResumeTemplate {
  classic('Classic'),
  modern('Modern'),
  banner('Banner');

  final String label;

  const ResumeTemplate(this.label);
}

/// สีหลักของเรซูเม่ (ARGB)
enum ResumeColor {
  indigo('น้ำเงิน', 'Indigo', 0xFF3F51B5),
  teal('เขียว', 'Teal', 0xFF00796B),
  maroon('แดงเลือดหมู', 'Maroon', 0xFF8E2442),
  charcoal('เทาเข้ม', 'Charcoal', 0xFF37474F),
  orange('ส้มอิฐ', 'Burnt orange', 0xFFC0501F);

  final String label;
  final String labelEn;
  final int argb;

  const ResumeColor(this.label, this.labelEn, this.argb);
}

class ResumeData {
  final String fullName;
  final String headline;
  final String email;
  final String phone;
  final String location;
  final String links;
  final String summary;
  final List<ResumeEntry> education;
  final List<ResumeEntry> experience;
  final List<ResumeEntry> projects;
  final String skills;
  final String languages;
  final ResumeTemplate template;
  final ResumeColor color;

  /// รูปถ่าย (JPEG/PNG เข้ารหัส base64) ว่าง = ไม่ใส่รูป
  final String photo;

  const ResumeData({
    this.fullName = '',
    this.headline = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.links = '',
    this.summary = '',
    this.education = const [],
    this.experience = const [],
    this.projects = const [],
    this.skills = '',
    this.languages = '',
    this.template = ResumeTemplate.classic,
    this.color = ResumeColor.indigo,
    this.photo = '',
  });

  bool get hasPhoto => photo.isNotEmpty;

  Uint8List? get photoBytes {
    if (photo.isEmpty) return null;
    try {
      return base64Decode(photo);
    } catch (_) {
      return null;
    }
  }

  /// ข้อมูลเดิม แต่เปลี่ยนแบบและสี (ใช้ดูหน้าตาแต่ละแบบด้วยข้อมูลตัวอย่าง)
  ResumeData withLook(ResumeTemplate newTemplate, ResumeColor newColor) {
    return ResumeData(
      fullName: fullName,
      headline: headline,
      email: email,
      phone: phone,
      location: location,
      links: links,
      summary: summary,
      education: education,
      experience: experience,
      projects: projects,
      skills: skills,
      languages: languages,
      template: newTemplate,
      color: newColor,
      photo: photo,
    );
  }

  /// ทักษะคั่นด้วยคอมมา
  List<String> get skillList => skills
      .split(',')
      .map((skill) => skill.trim())
      .where((skill) => skill.isNotEmpty)
      .toList();

  List<String> get contactItems => [
        email,
        phone,
        location,
        ...links.split('\n'),
      ].map((item) => item.trim()).where((item) => item.isNotEmpty).toList();

  /// ฟอนต์มาตรฐานของ PDF รองรับเฉพาะอักษรละติน (เรซูเม่ภาษาอังกฤษ)
  bool get hasNonLatinText {
    final all = [
      fullName,
      headline,
      email,
      phone,
      location,
      links,
      summary,
      skills,
      languages,
      for (final e in [...education, ...experience, ...projects])
        '${e.title}${e.organization}${e.period}${e.details}${e.link}',
    ].join();

    return RegExp(r'[^\u0000-ɏ‐-‧‰-⁞]').hasMatch(all);
  }

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'headline': headline,
        'email': email,
        'phone': phone,
        'location': location,
        'links': links,
        'summary': summary,
        'education': education.map((e) => e.toJson()).toList(),
        'experience': experience.map((e) => e.toJson()).toList(),
        'projects': projects.map((e) => e.toJson()).toList(),
        'skills': skills,
        'languages': languages,
        'template': template.name,
        'color': color.name,
        'photo': photo,
      };

  static List<ResumeEntry> _entries(dynamic value) {
    if (value is! List) return const [];

    return value
        .whereType<Map>()
        .map((e) => ResumeEntry.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  factory ResumeData.fromJson(Map<String, dynamic> json) {
    return ResumeData(
      fullName: json['fullName'] as String? ?? '',
      headline: json['headline'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      location: json['location'] as String? ?? '',
      links: json['links'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      education: _entries(json['education']),
      experience: _entries(json['experience']),
      projects: _entries(json['projects']),
      skills: json['skills'] as String? ?? '',
      languages: json['languages'] as String? ?? '',
      template: ResumeTemplate.values.firstWhere(
        (t) => t.name == json['template'],
        orElse: () => ResumeTemplate.classic,
      ),
      color: ResumeColor.values.firstWhere(
        (c) => c.name == json['color'],
        orElse: () => ResumeColor.indigo,
      ),
      photo: json['photo'] as String? ?? '',
    );
  }
}
