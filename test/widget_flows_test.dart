import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/app.dart';
import 'package:firstpay/core/i18n/app_language.dart';
import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/checklist/domain/checklist_data.dart';
import 'package:firstpay/features/checklist/presentation/checklist_page.dart';
import 'package:firstpay/features/dashboard/presentation/dashboard_page.dart';
import 'package:firstpay/features/salary/presentation/salary_page.dart';

/// เปิดหน้าบนจอขนาดมือถือ (360×800) พร้อมกำหนดขนาดตัวอักษรได้
Future<void> pumpPage(
  WidgetTester tester,
  Widget page, {
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: child!,
      ),
      home: page,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.profile.value = null;
    AppStorage.completedTasks.value = <String>{};
    AppStorage.savedInputs = {};
    AppStorage.language.value = AppLanguage.th;
  });

  testWidgets('กรอกเงินเดือน 30,000 แล้วได้เงินเดือนสุทธิถูกต้อง และจำค่าที่กรอกไว้',
      (tester) async {
    await pumpPage(tester, const SalaryPage());

    await tester.enterText(find.byType(TextField).first, '30000');

    final button = find.text('คำนวณเงินเดือน');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();

    // 30,000 − ประกันสังคม 875 − ภาษี 1,975/12 ≈ 28,960
    expect(find.text('28,960 บาท'), findsOneWidget);
    expect(find.text('875 บาท'), findsOneWidget);

    expect(AppStorage.savedInputs['salary']?['salary'], '30000');
  });

  testWidgets('ติ๊กเช็กลิสต์แล้วบันทึกลงเครื่อง', (tester) async {
    await pumpPage(tester, const ChecklistPage());

    expect(
      find.text('ทำแล้ว 0 จาก ${checklistItems.length} ข้อ'),
      findsOneWidget,
    );

    // เลื่อนลงจนเห็นข้อแรก (การ์ดความคืบหน้าและเดดไลน์อยู่ด้านบน)
    final checkboxes = find.byType(Checkbox);
    for (var i = 0; i < 20 && checkboxes.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -200));
      await tester.pumpAndSettle();
    }
    final firstCheckbox = find.byType(Checkbox).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.pumpAndSettle();
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(AppStorage.completedTasks.value, contains('grad_documents'));

    // เลื่อนกลับขึ้นไปดูการ์ดความคืบหน้า
    await tester.drag(find.byType(ListView).first, const Offset(0, 2000));
    await tester.pumpAndSettle();

    expect(
      find.text('ทำแล้ว 1 จาก ${checklistItems.length} ข้อ'),
      findsOneWidget,
    );

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('checklist_done'), contains('grad_documents'));
  });

  testWidgets('ค้นหาแล้วมีปุ่มกลับ กดแล้วกลับหน้าหลัก', (tester) async {
    await pumpPage(tester, const DashboardPage());
    expect(find.byIcon(Icons.arrow_back), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'ไม่มีประกัน');
    await tester.pumpAndSettle();
    expect(find.textContaining('ไม่มีประกันสังคม'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back), findsNothing);
    expect(find.textContaining('ไม่มีประกันสังคม'), findsNothing);
  });

  for (final scale in [1.0, 1.5, 2.0]) {
    testWidgets('ตัวอักษรขนาด ${scale}x หน้าหลักและเช็กลิสต์ไม่ล้น',
        (tester) async {
      await pumpPage(tester, const DashboardPage(), textScale: scale);
      expect(tester.takeException(), isNull);

      await pumpPage(tester, const ChecklistPage(), textScale: scale);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('จอคอมกว้าง เนื้อหาไม่ยืดเกิน 720 และอยู่ตรงกลาง', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const JobberStarterPackApp());
    await tester.pumpAndSettle();

    final navBar = tester.getRect(find.byType(NavigationBar));
    expect(navBar.width, lessThanOrEqualTo(720));
    expect(navBar.center.dx, closeTo(720, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('จอมือถือ ใช้ความกว้างเต็มจอเหมือนเดิม', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const JobberStarterPackApp());
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byType(NavigationBar)).width, 360);
  });

  testWidgets('กดปุ่ม EN บนหน้าหลัก เมนูเปลี่ยนเป็นภาษาอังกฤษ และจำไว้', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const JobberStarterPackApp());
    await tester.pumpAndSettle();

    expect(find.text('หน้าหลัก'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('After-graduation checklist'), findsOneWidget);

    // หมวดอยู่ใต้แถบแนะนำ เลื่อนลงไปหาก่อน
    await tester.scrollUntilVisible(
      find.text('Job hunting'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(DashboardPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Job hunting'), findsWidgets);
    expect(AppStorage.language.value, AppLanguage.en);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('language'), 'en');

    // กลับเป็นภาษาไทย
    await tester.tap(find.text('ไทย'));
    await tester.pumpAndSettle();
    expect(find.text('หน้าหลัก'), findsOneWidget);
  });
}
