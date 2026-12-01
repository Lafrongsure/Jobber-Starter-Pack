import 'package:flutter/material.dart';

import '../../../core/i18n/app_language.dart';

import '../domain/feature_catalog.dart';

/// หน้ารวมเครื่องมือของแต่ละหมวด
class CategoryPage extends StatelessWidget {
  final FeatureCategory category;

  const CategoryPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(category.title, category.titleEn)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in category.items) FeatureTile(item: item),
        ],
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final FeatureLink item;

  const FeatureTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Text(
          item.emoji,
          style: const TextStyle(fontSize: 28),
        ),
        title: Text(
          context.tr(item.title, item.titleEn),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(context.tr(item.subtitle, item.subtitleEn)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, item.route),
      ),
    );
  }
}
