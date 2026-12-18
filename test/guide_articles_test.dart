import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/checklist/domain/checklist_data.dart';
import 'package:firstpay/features/dashboard/domain/feature_catalog.dart';
import 'package:firstpay/features/guide/domain/guide_articles.dart';
import 'package:firstpay/features/guide/presentation/guide_article_page.dart';

void main() {
  test('คู่มือทุกเรื่องแปลครบ ภาษาไทยและอังกฤษจำนวนข้อเท่ากัน', () {
    for (final article in guideArticles) {
      expect(article.sections, isNotEmpty, reason: article.id);
      expect(article.sources, isNotEmpty, reason: article.id);
      for (final section in article.sections) {
        expect(section.points.length, section.pointsEn.length,
            reason: '${article.id}: ${section.title}');
        expect(section.intro == null, section.introEn == null,
            reason: '${article.id}: ${section.title}');
      }
      expect(article.tip == null, article.tipEn == null, reason: article.id);
    }
  });

  test('คู่มือใหม่อยู่ในหน้าแรกและเชื่อมกับเช็กลิสต์', () {
    final routes = [
      for (final category in featureCategories)
        for (final item in category.items) item.route,
    ];
    expect(routes, containsAll(['/tax-filing', '/sso-benefits', '/probation', '/resigning', '/scams', '/government-jobs']));

    final checklistRoutes = checklistItems.map((item) => item.route);
    expect(checklistRoutes, containsAll(['/tax-filing', '/sso-benefits', '/probation', '/scams']));
  });

  testWidgets('เปิดคู่มือยื่นภาษีแล้วเห็นหัวข้อ', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: GuideArticlePage(article: taxFilingGuide)),
    );

    expect(find.text('ยื่นภาษีออนไลน์'), findsOneWidget);
    expect(find.text('ยื่นเมื่อไร ใครต้องยื่น'), findsOneWidget);
  });
}
