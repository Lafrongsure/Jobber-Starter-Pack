import 'package:flutter/material.dart';
import '../../../shared/widgets/feedback.dart';

import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';
import '../domain/guide_article.dart';

/// แสดงคู่มือ 1 เรื่อง ตามภาษาที่เลือก
class GuideArticlePage extends StatelessWidget {
  final GuideArticle article;

  const GuideArticlePage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final english = context.isEnglish;

    return Scaffold(
      appBar: AppBar(
        title: Text(english ? article.titleEn : article.title),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SourceNote(
            label: english ? article.sourceLabelEn : article.sourceLabel,
            sources: article.sources,
          ),
          Text(
            english ? article.headingEn : article.heading,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          for (final section in article.sections)
            _SectionCard(section: section, english: english),
          if (article.tip != null) ...[
            const SizedBox(height: 4),
            InfoBox(english ? (article.tipEn ?? article.tip!) : article.tip!),
          ],
          const SizedBox(height: 12),
          for (final action in article.actions)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, action.route),
                icon: const Icon(Icons.arrow_forward),
                label: Text(english ? action.labelEn : action.label),
              ),
            ),
          const SizedBox(height: 8),
          const Align(alignment: Alignment.centerLeft, child: FeedbackButton()),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final GuideSection section;
  final bool english;

  const _SectionCard({required this.section, required this.english});

  @override
  Widget build(BuildContext context) {
    final intro = english ? section.introEn : section.intro;
    final points = english ? section.pointsEn : section.points;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              english ? section.titleEn : section.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            if (intro != null) ...[
              const SizedBox(height: 6),
              Text(
                intro,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 8),
            for (final point in points)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• $point', style: const TextStyle(height: 1.5)),
              ),
          ],
        ),
      ),
    );
  }
}
