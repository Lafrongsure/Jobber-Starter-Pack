import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/app.dart';
import 'package:firstpay/core/i18n/app_language.dart';
import 'package:firstpay/core/storage/app_storage.dart';

/// เปิดทุกหน้าบนจอมือถือเล็ก (360 กว้าง) ตอนผู้ใช้ตั้งตัวอักษรใหญ่ 2 เท่า
/// แล้วเลื่อนลงจนสุด ถ้ามีข้อความล้นกรอบ (overflow) เทสต์จะบอกว่าหน้าไหน
const _pages = [
  '/',
  '/checklist',
  '/calendar',
  '/salary',
  '/tax',
  '/tax-deduction',
  '/social-security',
  '/tools/ot',
  '/tools/offers',
  '/tools/living',
  '/tools/freelance-tax',
  '/tools/unemployment',
  '/financial-planning',
  '/salary-negotiation',
  '/investment',
  '/debt',
  '/payslip',
  '/english',
  '/email-templates',
  '/labor',
  '/profile',
  '/interview',
  '/resume',
  '/student-loan',
  '/glossary',
  '/links',
  '/renting',
  '/tax-filing',
  '/sso-benefits',
  '/probation',
  '/resigning',
  '/scams',
  '/email-etiquette',
  '/government-jobs',
  '/install',
  '/share',
  '/backup',
];

/// หน้าเครื่องคิดเลข: กรอกตัวเลขแล้วกดคำนวณ เพื่อตรวจหน้าผลลัพธ์ด้วย
const _calculators = {
  '/salary',
  '/tax',
  '/tax-deduction',
  '/social-security',
  '/tools/ot',
  '/tools/living',
  '/tools/freelance-tax',
  '/tools/unemployment',
};

final _downScroll = find.byWidgetPredicate(
  (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
);

Future<void> _scrollToEnd(WidgetTester tester) async {
  for (var i = 0; i < 25; i++) {
    if (_downScroll.evaluate().isEmpty) return;
    await tester.drag(_downScroll.first, const Offset(0, -500), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.profile.value = null;
    AppStorage.completedTasks.value = <String>{};
    AppStorage.savedInputs = {};
    AppStorage.language.value = AppLanguage.th;
    AppStorage.onboardingDone.value = true;
  });

  for (final scale in [2.0]) {
    for (final route in _pages) {
      testWidgets('ตัวอักษร ${scale}x หน้า $route ไม่ล้นบนจอ 360', (tester) async {
        tester.view.physicalSize = const Size(1080, 2340);
        tester.view.devicePixelRatio = 3.0;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await tester.pumpWidget(const JobberStarterPackApp());
        await tester.pumpAndSettle();

        if (route != '/') {
          final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
          navigator.pushNamed(route);
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull);

        if (_calculators.contains(route)) {
          final fields = find.byType(TextField);
          final count = fields.evaluate().length;
          for (var i = 0; i < count && i < 3; i++) {
            await tester.enterText(fields.at(i), '30000');
          }
          await tester.pump();
          final calc = find.byWidgetPredicate((w) => w is FilledButton);
          if (calc.evaluate().isNotEmpty) {
            await tester.ensureVisible(calc.first);
            await tester.pumpAndSettle();
            await tester.tap(calc.first, warnIfMissed: false);
            await tester.pumpAndSettle();
          }
          expect(tester.takeException(), isNull);
        }

        await _scrollToEnd(tester);
      });
    }
  }
}
