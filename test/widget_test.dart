import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/app.dart';

void main() {
  testWidgets(
    'FirstPay app loads',
    (tester) async {
      await tester.pumpWidget(
        const FirstPayApp(),
      );

      expect(
        find.text('FirstPay'),
        findsOneWidget,
      );
    },
  );
}
