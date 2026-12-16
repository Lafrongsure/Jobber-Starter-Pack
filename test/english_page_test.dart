import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/english/presentation/english_page.dart';

void main() {
  testWidgets('การ์ดแรกกางให้เห็นแบบอื่นเลย การ์ดอื่นกดปุ่มดูได้', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EnglishPage()));
    await tester.pumpAndSettle();

    // การ์ดแรกกางอยู่แล้ว
    expect(find.textContaining("Hey all, I'm [name]"), findsOneWidget);
    expect(find.textContaining('Good morning, everyone'), findsOneWidget);

    // การ์ดที่สองยังไม่กาง แต่มีปุ่มบอกชัด
    expect(find.text("It's a pleasure to meet you. I look forward to working with you."), findsNothing);
    final buttons = find.text('ดูแบบสุภาพกว่า / เป็นกันเอง');
    for (var i = 0; i < 20 && buttons.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -200));
      await tester.pumpAndSettle();
    }
    final more = buttons.first;
    await tester.ensureVisible(more);
    await tester.pumpAndSettle();
    await tester.tap(more);
    await tester.pumpAndSettle();
    expect(find.text("It's a pleasure to meet you. I look forward to working with you."), findsOneWidget);
  });

  testWidgets('เปลี่ยนหมวดเป็นแชตแล้วเห็นประโยคแชต', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EnglishPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('แชตกับหัวหน้าและทีม'));
    await tester.pumpAndSettle();
    expect(find.textContaining('do you have a minute?'), findsOneWidget);
  });
}
