import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/shared/widgets/emoji_icon.dart';
import 'package:firstpay/shared/widgets/number_field.dart';
import 'package:firstpay/shared/widgets/result_share.dart';

void main() {
  testWidgets('กดคัดลอกผล ได้ข้อความสรุปพร้อมลิงก์แอป', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ResultShare(
              title: 'เงินเดือนสุทธิ',
              children: [
                ResultRow('เงินเดือน', '30,000 บาท'),
                ResultRow('สุทธิ', '28,960 บาท'),
                InfoBox('💡 ค่าประมาณเท่านั้น'),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('คัดลอกผลไปส่งต่อ'));
    await tester.pump();

    expect(copied, isNotNull);
    expect(copied, startsWith('เงินเดือนสุทธิ'));
    expect(copied, contains('เงินเดือน: 30,000 บาท'));
    expect(copied, contains('สุทธิ: 28,960 บาท'));
    expect(copied, isNot(contains('ค่าประมาณ')));
    expect(copied, contains('lafrongsure.github.io'));
  });

  testWidgets('InfoBox เปลี่ยนอีโมจินำหน้าเป็นไอคอน', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: InfoBox('💡 เคล็ดลับ'))),
    );
    expect(find.byIcon(Icons.lightbulb_outline), findsOneWidget);
    expect(find.text('เคล็ดลับ'), findsOneWidget);
  });

  test('อีโมจิประจำรายการมีไอคอนแทน', () {
    expect(iconForEmoji('🧾'), Icons.receipt_long_outlined);
    expect(iconForEmoji('⚖️'), Icons.balance);
    expect(iconForEmoji('🦄'), isNull);
  });
}
