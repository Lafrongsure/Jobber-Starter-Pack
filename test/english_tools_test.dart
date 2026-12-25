import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/core/i18n/app_language.dart';
import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/debt/presentation/debt_page.dart';
import 'package:firstpay/features/investment/presentation/investment_page.dart';
import 'package:firstpay/features/salary/presentation/payslip_page.dart';
import 'package:firstpay/features/salary/presentation/salary_negotiation_page.dart';

/// เปิดหน้าในโหมดภาษาอังกฤษ
Future<void> _pumpEnglish(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
  // ตัวเลขเงิน (formatBaht) อ่านภาษาจาก AppStorage จึงตั้งที่นั่นด้วย
  AppStorage.language.value = AppLanguage.en;
  addTearDown(() => AppStorage.language.value = AppLanguage.th);
  await tester.pumpWidget(
    LanguageScope(
      notifier: AppStorage.language,
      child: MaterialApp(home: page),
    ),
  );
  await tester.pumpAndSettle();
}

/// ข้อความที่มองเห็นบนจอทั้งหมด
List<String> _visibleTexts(WidgetTester tester) => [
      for (final w in tester.widgetList<Text>(find.byType(Text)))
        if (w.data != null) w.data!,
    ];

final _thai = RegExp(r'[\u0E00-\u0E7F]');

void main() {
  final pages = <String, Widget>{
    'Start investing': const InvestmentPage(),
    'Manage credit and debt': const DebtPage(),
    'Read your payslip': const PayslipPage(),
    'Salary negotiation': const SalaryNegotiationPage(),
  };

  pages.forEach((heading, page) {
    testWidgets('โหมดอังกฤษ: "$heading" แปลครบ ไม่มีภาษาไทยและไม่มีแถบเนื้อหาภาษาไทย',
        (tester) async {
      await _pumpEnglish(tester, page);
      expect(find.text(heading), findsWidgets);
      expect(find.textContaining('The detailed content on this page is in Thai'), findsNothing);
      final thaiLeft = _visibleTexts(tester).where(_thai.hasMatch).toList();
      expect(thaiLeft, isEmpty, reason: 'ยังมีข้อความไทย: $thaiLeft');
    });
  });

  testWidgets('โหมดอังกฤษ: คำนวณหนี้แล้วผลเป็นภาษาอังกฤษ', (tester) async {
    await _pumpEnglish(tester, const DebtPage());
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '30000');
    await tester.enterText(fields.at(1), '150000');
    await tester.enterText(fields.at(2), '5000');
    await tester.tap(find.text('Calculate debt ratio'));
    await tester.pumpAndSettle();
    expect(find.text('Debt-to-income ratio'), findsOneWidget);
    expect(find.textContaining('Your debt load is healthy'), findsOneWidget);
    final thaiLeft = _visibleTexts(tester).where(_thai.hasMatch).toList();
    expect(thaiLeft, isEmpty, reason: 'ยังมีข้อความไทย: $thaiLeft');
  });
}
