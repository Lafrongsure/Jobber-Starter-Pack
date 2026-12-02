import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/guide_data.dart';

class LinksPage extends StatelessWidget {
  const LinksPage({super.key});

  Future<void> _open(BuildContext context, String url) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('เปิดลิงก์ไม่ได้: $url', 'Could not open link: $url'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ลิงก์และแอปทางการ', 'Official links')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final group in linkGroups) ...[
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Text(
                group.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            for (final link in group.links)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Text(
                    link.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                  title: Text(
                    link.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(link.description),
                  trailing: const Icon(Icons.open_in_new, size: 20),
                  onTap: () => _open(context, link.url),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
