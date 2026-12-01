import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/resume/domain/resume_data.dart';
import 'package:firstpay/features/resume/domain/resume_pdf.dart';

void main() {
  const resume = ResumeData(
    fullName: 'Somchai Jaidee',
    headline: 'Junior Flutter Developer',
    email: 'somchai@example.com',
    links: 'github.com/somchai\n\nlinkedin.com/in/somchai',
    skills: 'Flutter, Dart, , SQL',
    experience: [
      ResumeEntry(
        title: 'Intern',
        organization: 'ACME',
        details: '- Built a dashboard\n\n• Wrote tests',
      ),
      ResumeEntry(),
    ],
    template: ResumeTemplate.modern,
  );

  test('แยก skills, contact และ bullet ได้ถูกต้อง', () {
    expect(resume.skillList, ['Flutter', 'Dart', 'SQL']);
    expect(resume.contactItems, [
      'somchai@example.com',
      'github.com/somchai',
      'linkedin.com/in/somchai',
    ]);
    expect(resume.experience.first.bullets, [
      'Built a dashboard',
      'Wrote tests',
    ]);
    expect(resume.experience.last.isEmpty, isTrue);
  });

  test('ตรวจเจอภาษาไทยในเรซูเม่', () {
    expect(resume.hasNonLatinText, isFalse);
    expect(
      const ResumeData(fullName: 'สมชาย ใจดี').hasNonLatinText,
      isTrue,
    );
  });

  test('แปลงเป็น JSON แล้วกลับมาได้ค่าเดิม', () {
    final restored = ResumeData.fromJson(resume.toJson());

    expect(restored.fullName, 'Somchai Jaidee');
    expect(restored.template, ResumeTemplate.modern);
    expect(restored.experience.length, 2);
    expect(restored.experience.first.organization, 'ACME');
  });

  test('สร้าง PDF ได้ทั้ง 2 แบบ', () async {
    for (final template in ResumeTemplate.values) {
      final bytes = await ResumePdf.build(
        ResumeData.fromJson({
          ...resume.toJson(),
          'template': template.name,
        }),
      );

      // ไฟล์ PDF ขึ้นต้นด้วย %PDF
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
    }
  });
}
