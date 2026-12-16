import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/email/domain/email_templates_data.dart';
import 'package:firstpay/features/email/presentation/email_template_detail_page.dart';
import 'package:firstpay/features/guide/domain/guide_articles.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.savedInputs = {};
    AppStorage.resume = null;
  });

  test('เลือกผม/ดิฉัน แล้วแทนคำในอีเมลไทยครบ', () {
    const text = 'ดิฉัน/ผม ขอลาป่วย ขอบคุณครับ/ค่ะ';
    expect(ThaiPronoun.male.apply(text), 'ผม ขอลาป่วย ขอบคุณครับ');
    expect(ThaiPronoun.female.apply(text), 'ดิฉัน ขอลาป่วย ขอบคุณค่ะ');

    for (final template in emailTemplates) {
      final body = ThaiPronoun.male.apply(template.thai.body);
      expect(body.contains('ดิฉัน/ผม') || body.contains('ครับ/ค่ะ'), isFalse,
          reason: template.title);
    }
  });

  test('ลิงก์เปิดแอปอีเมล: ช่องว่างเป็น %20 ไม่ใช่ +', () {
    final uri = mailtoUri(to: 'boss@company.com', subject: 'Sick leave', body: 'Hi boss\nThanks');
    final text = uri.toString();
    expect(text, startsWith('mailto:boss@company.com?subject=Sick%20leave'));
    expect(text, contains('body=Hi%20boss%0AThanks'));
    expect(text, isNot(contains('+')));

    final gmail = gmailComposeUri(to: '', subject: 'A', body: 'B');
    expect(gmail.host, 'mail.google.com');
    expect(gmail.queryParameters['su'], 'A');
  });

  test('อีเมลมี 18 แบบ ทุกแบบมีไทย อังกฤษ และเคล็ดลับ', () {
    expect(emailTemplates.length, greaterThanOrEqualTo(18));
    for (final template in emailTemplates) {
      expect(template.thai.body.trim(), isNotEmpty, reason: template.title);
      expect(template.english.body.trim(), isNotEmpty, reason: template.title);
      expect(template.tips, isNotEmpty, reason: template.title);
    }
  });

  test('คู่มือมารยาทอีเมลแปลครบทุกข้อ', () {
    for (final section in emailEtiquetteGuide.sections) {
      expect(section.points.length, section.pointsEn.length, reason: section.title);
    }
  });

  testWidgets('กรอกชื่อในอีเมลหนึ่ง เปิดอีกแบบแล้วชื่อเติมให้เอง', (tester) async {
    final sick = emailTemplates.firstWhere((t) => t.title == 'ลาป่วย');
    final wfh = emailTemplates.firstWhere((t) => t.title == 'ขอทำงานจากที่บ้าน');

    await tester.pumpWidget(MaterialApp(home: EmailTemplateDetailPage(template: sick)));
    await tester.enterText(find.widgetWithText(TextField, '★ ชื่อของคุณ'), 'สมชาย ใจดี');
    await tester.tap(find.text('ผม / ครับ'));
    await tester.pumpAndSettle();

    // ออกจากหน้า แล้วเปิดอีกแบบ
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();
    await tester.pumpWidget(MaterialApp(home: EmailTemplateDetailPage(template: wfh)));
    await tester.pumpAndSettle();

    final name = tester.widget<TextField>(find.widgetWithText(TextField, '★ ชื่อของคุณ'));
    expect(name.controller!.text, 'สมชาย ใจดี');
    // จำ ผม/ครับ ไว้ด้วย: ในตัวอย่างไม่มี "ดิฉัน/ผม" เหลือ
    expect(find.textContaining('ดิฉัน/ผม'), findsNothing);
  });
}
