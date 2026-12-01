import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/dashboard/domain/feature_catalog.dart';

void main() {
  test('เครื่องมือแต่ละอันอยู่ในหมวดเดียว ไม่ซ้ำกัน', () {
    final routes = [
      for (final category in featureCategories)
        for (final item in category.items) item.route,
    ];

    expect(routes.toSet().length, routes.length);
  });

  test('ค้นหาเครื่องมือได้จากชื่อและหมวด', () {
    final ot = searchFeatures('OT').map((item) => item.route);
    expect(ot, contains('/tools/ot'));

    final tax = searchFeatures('ภาษี').map((item) => item.route);
    expect(tax, containsAll(['/tax', '/tax-deduction', '/tools/freelance-tax']));

    expect(searchFeatures('   '), isEmpty);
  });
}
