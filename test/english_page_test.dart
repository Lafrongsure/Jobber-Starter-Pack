import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/english/presentation/english_page.dart';

void main() {
  testWidgets('แตะประโยคแล้วเห็นแบบสุภาพกว่าและแบบเป็นกันเอง', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EnglishPage()));
    await tester.pumpAndSettle();

    final first = find.textContaining("Hi everyone, I'm [name]");
    expect(first, findsOneWidget);
    expect(find.text('พูดแบบอื่น'), findsNothing);

    await tester.tap(first);
    await tester.pumpAndSettle();

    expect(find.text('พูดแบบอื่น'), findsOneWidget);
    expect(find.textContaining("Hey all, I'm [name]"), findsOneWidget);
    expect(find.textContaining('Good morning, everyone'), findsOneWidget);
  });

  testWidgets('เปลี่ยนหมวดเป็นแชตแล้วเห็นประโยคแชต', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EnglishPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('แชตกับหัวหน้าและทีม'));
    await tester.pumpAndSettle();
    expect(find.textContaining('do you have a minute?'), findsOneWidget);
  });
}
