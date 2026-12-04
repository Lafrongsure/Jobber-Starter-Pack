import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/shared/utils/input_checks.dart';
import 'package:firstpay/shared/widgets/number_field.dart';

void main() {
  testWidgets('ตัวตรวจค่า: ค่าปกติไม่เตือน ค่าแปลกเตือน', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    })));

    final hours = InputChecks.workHoursPerDay(ctx);
    expect(hours(8), isNull);
    expect(hours(10), contains('8 ชม.'));

    final salary = InputChecks.monthlySalary(ctx);
    expect(salary(30000), isNull);
    expect(salary(5000), contains('ค่าแรงขั้นต่ำ'));
    expect(salary(3600000), isNotNull);

    final annual = InputChecks.annualIncome(ctx);
    expect(annual(360000), isNull);
    expect(annual(30000), contains('ทั้งปี'));

    expect(InputChecks.socialSecurityYear(ctx)(10500), isNull);
    expect(InputChecks.socialSecurityYear(ctx)(21000), isNotNull);
    expect(InputChecks.bonusMonths(ctx)(2), isNull);
    expect(InputChecks.bonusMonths(ctx)(50000), isNotNull);
    expect(InputChecks.capped(ctx, 100000)(120000), isNotNull);
    expect(InputChecks.percentOfIncome(ctx, 0.15, () => 300000)(60000), isNotNull);
    expect(InputChecks.percentOfIncome(ctx, 0.15, () => 300000)(30000), isNull);
  });

  testWidgets('พิมพ์ชั่วโมงทำงาน 10 แล้วขึ้นคำเตือน แต่ยังกรอกได้ตามปกติ', (tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => NumberField(
              controller: controller,
              label: 'ชั่วโมง',
              check: InputChecks.workHoursPerDay(context),
            ),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '8');
    await tester.pump();
    expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);

    await tester.enterText(find.byType(TextField), '10');
    await tester.pump();
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    expect(controller.text, '10');
  });
}
