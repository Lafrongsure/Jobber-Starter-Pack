import 'package:flutter_test/flutter_test.dart';
import 'package:firstpay/features/resume/domain/resume_samples.dart';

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

  test('เรซูเม่ตัวอย่างครบทุกส่วน เป็นภาษาอังกฤษ และสร้าง PDF ได้', () async {
    expect(resumeSamples.length, greaterThanOrEqualTo(3));

    for (final sample in resumeSamples) {
      final data = sample.data;
      expect(data.fullName, isNotEmpty);
      expect(data.summary, isNotEmpty);
      expect(data.experience, isNotEmpty);
      expect(data.education, isNotEmpty);
      expect(data.skillList, isNotEmpty);
      expect(data.hasNonLatinText, isFalse, reason: sample.fieldEn);

      final bytes = await ResumePdf.build(data);
      expect(bytes.length, greaterThan(1000));
    }
  });

  test('ทุกแบบและทุกสีสร้าง PDF ได้ และจำสีที่เลือกไว้', () async {
    for (final template in ResumeTemplate.values) {
      for (final color in ResumeColor.values) {
        final data = ResumeData(
          fullName: 'Test Person',
          headline: 'Graduate',
          email: 'test@example.com',
          skills: 'Excel, Teamwork',
          experience: const [ResumeEntry(title: 'Intern', details: 'Did things')],
          template: template,
          color: color,
        );
        final bytes = await ResumePdf.build(data);
        expect(bytes.length, greaterThan(1000), reason: '$template $color');
      }
    }

    const saved = ResumeData(fullName: 'A', color: ResumeColor.maroon);
    expect(ResumeData.fromJson(saved.toJson()).color, ResumeColor.maroon);
    expect(ResumeData.fromJson({'fullName': 'A'}).color, ResumeColor.indigo);
  });

  test('ตัวอย่างแต่ละสายหน้าตาไม่ซ้ำกัน', () {
    final looks = resumeSamples
        .map((sample) => '${sample.data.template}-${sample.data.color}')
        .toSet();
    expect(looks.length, resumeSamples.length);
  });
}
