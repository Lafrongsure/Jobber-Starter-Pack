import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/shared/widgets/field_help.dart';
import 'package:firstpay/shared/widgets/number_field.dart';

void main() {
  test('คำอธิบายทุกช่องมีทั้งไทยและอังกฤษ', () {
    for (final help in FieldHelp.values) {
      expect(help.title, isNotEmpty, reason: help.name);
      expect(help.titleEn, isNotEmpty, reason: help.name);
      expect(help.body.length, greaterThan(20), reason: help.name);
      expect(help.bodyEn.length, greaterThan(20), reason: help.name);
    }
  });

  testWidgets('กดปุ่ม ⓘ แล้วเห็นคำอธิบายว่า PVD คืออะไร', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NumberField(
            controller: TextEditingController(),
            label: 'PVD',
            help: FieldHelp.providentFund,
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.info_outline));
    await tester.pumpAndSettle();

    expect(find.text('กองทุนสำรองเลี้ยงชีพ (PVD)'), findsOneWidget);
    expect(find.textContaining('สลิปเงินเดือน'), findsOneWidget);

    await tester.tap(find.text('เข้าใจแล้ว'));
    await tester.pumpAndSettle();
    expect(find.text('กองทุนสำรองเลี้ยงชีพ (PVD)'), findsNothing);
  });
}
