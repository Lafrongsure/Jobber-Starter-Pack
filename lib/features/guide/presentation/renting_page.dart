import 'package:flutter/material.dart';

import '../domain/guide_articles.dart';
import 'guide_article_page.dart';

/// เช่าหอ/คอนโดครั้งแรก (เนื้อหาอยู่ใน [rentingGuide] มีทั้งไทยและอังกฤษ)
class RentingPage extends StatelessWidget {
  const RentingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const GuideArticlePage(article: rentingGuide);
  }
}
