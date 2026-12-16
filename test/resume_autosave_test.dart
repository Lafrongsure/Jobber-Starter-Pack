import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/resume/presentation/resume_page.dart';

/// เลื่อนหน้าลงทีละนิดจนช่องนั้นถูกสร้างขึ้น (ช่องกรอกอยู่ใต้ส่วนเลือกแบบ)
Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 30 && finder.evaluate().isEmpty; i++) {
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await tester.pump();
  }
  await tester.ensureVisible(finder);
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.resume = null;
  });

  testWidgets('เรซูเม่บันทึกเองระหว่างพิมพ์ และตอนกดย้อนกลับ', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ResumePage()),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // พิมพ์แล้วหยุดพิมพ์ครู่หนึ่ง บันทึกเอง
    final name = find.widgetWithText(TextField, 'Full name');
    await _scrollTo(tester, name);
    await tester.enterText(name, 'Somchai Jaidee');
    await tester.pump(const Duration(seconds: 1));
    expect(AppStorage.resume?.fullName, 'Somchai Jaidee');

    // พิมพ์แล้วกดย้อนกลับทันที ก็ยังไม่หาย
    final headline = find.widgetWithText(TextField, 'Job title / headline');
    await _scrollTo(tester, headline);
    await tester.enterText(headline, 'Data Analyst');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(AppStorage.resume?.headline, 'Data Analyst');
  });
}
