import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/app_language.dart';
import '../domain/labor_law_data.dart';

/// ชื่อมาตรา + ปุ่ม "อ่านตัวบท" ไปหน้ากฎหมายฉบับนั้นบนเว็บหน่วยงานรัฐ
class LawSectionLabel extends StatelessWidget {
  final String section;
  final double fontSize;

  const LawSectionLabel(this.section, {super.key, this.fontSize = 14});

  Future<void> _open(BuildContext context, String url) async {
    final opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('เปิดลิงก์ไม่ได้: $url', 'Could not open link: $url'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final source = actFor(section);
    final label = Text(
      section,
      style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: primary),
    );
    if (source == null) return label;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        label,
        TextButton.icon(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            minimumSize: const Size(0, 32),
            visualDensity: VisualDensity.compact,
            textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: fontSize - 1,
              decoration: TextDecoration.underline,
            ),
          ),
          icon: const Icon(Icons.open_in_new, size: 14),
          label: Text(context.tr('อ่านตัวบท', 'Read the law')),
          onPressed: () => _open(context, source.url),
        ),
      ],
    );
  }
}
