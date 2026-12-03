import 'package:flutter/material.dart';
import '../../../shared/widgets/thai_content_notice.dart';
import '../../../core/i18n/app_language.dart';

import '../domain/labor_law_data.dart';
import 'labor_law_page.dart';

class LaborSituationPage extends StatelessWidget {
  final LaborSituation situation;

  const LaborSituationPage({
    super.key,
    required this.situation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(situation.title),
        centerTitle: true,
      ),
      body: ThaiContentNotice(
        child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${situation.emoji} ${situation.title}',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            situation.subtitle,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),
          Text(
            context.tr('⚖️ กฎหมายว่ายังไง', '⚖️ What the law says'),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (final law in situation.laws)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      law.section,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      law.summary,
                      style: const TextStyle(height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            context.tr('✅ ควรทำอะไรต่อ', '✅ What to do next'),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < situation.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(situation.steps[i]),
                    ),
                  ),
                ],
              ),
            ),
          const LaborDisclaimer(),
        ],
      ),
      ),
    );
  }
}
