import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/shared/widgets/feedback.dart';

void main() {
  testWidgets('หน้าต่างแนะนำ: ต้องพิมพ์ก่อนถึงส่งได้ แล้วส่งประเภทกับข้อความไป', (tester) async {
    String? sentPage;
    FeedbackType? sentType;
    String? sentMessage;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => openFeedback(
                context,
                onSend: (page, type, message) async {
                  sentPage = page;
                  sentType = type;
                  sentMessage = message;
                  return true;
                },
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('แนะนำ / ปรับปรุงแอป'), findsOneWidget);

    // ยังไม่พิมพ์ ปุ่มส่งกดไม่ได้
    final send = find.widgetWithText(FilledButton, 'ส่ง');
    expect(tester.widget<FilledButton>(send).onPressed, isNull);

    await tester.tap(find.text('แจ้งปัญหา'));
    await tester.enterText(find.byType(TextField), 'หน้าภาษีหาปุ่มไม่เจอ');
    await tester.pump();
    await tester.tap(send);
    await tester.pumpAndSettle();

    expect(sentPage, '/');
    expect(sentType, FeedbackType.problem);
    expect(sentMessage, 'หน้าภาษีหาปุ่มไม่เจอ');
    expect(find.text('ส่งแล้ว ขอบคุณมากที่ช่วยบอกนะ'), findsOneWidget);
  });
}
