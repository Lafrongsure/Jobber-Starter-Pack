import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/app.dart';

void main() {
  testWidgets(
    'Jobber Starter Pack app loads',
    (tester) async {
      await tester.pumpWidget(
        const JobberStarterPackApp(),
      );

      expect(
        find.text('Jobber Starter Pack'),
        findsOneWidget,
      );
    },
  );
}
