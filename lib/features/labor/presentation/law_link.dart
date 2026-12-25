import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/data_sources.dart';
import '../../../core/i18n/app_language.dart';
import '../domain/labor_law_data.dart';
import '../domain/law_texts.dart';

/// เลขมาตราในป้าย เช่น "มาตรา 23, 27" → [23, 27], "มาตรา 76 (ต่อ)" → [76],
/// "พ.ร.บ.ประกันสังคม มาตรา 39 / 40 (ไม่ได้เป็นลูกจ้าง)" → [39, 40]
List<String> sectionNumbers(String label) {
  final match = RegExp(r'มาตรา\s*(.*)').firstMatch(label);
  if (match == null) return const [];
  final rest = match.group(1)!.replaceAll(RegExp(r'\([^)]*\)'), ' ');
  return [for (final m in RegExp(r'\d+(?:/\d+)?').allMatches(rest)) m.group(0)!];
}

/// ตัวบทของทุกมาตราในป้าย (เฉพาะที่มีในแอป) เรียงตามที่เขียนในป้าย
List<(String, LawSectionText)> lawTextsFor(String label) {
  final source = actFor(label);
  final Map<String, LawSectionText> texts;
  if (source == DataSources.laborProtectionAct) {
    texts = laborProtectionActText;
  } else if (source == DataSources.socialSecurityAct) {
    texts = socialSecurityActText;
  } else {
    return const [];
  }
  return [
    for (final number in sectionNumbers(label))
      if (texts[number] != null) (number, texts[number]!),
  ];
}

/// ลิงก์ไฟล์ PDF ทางการ เปิดที่หน้าของมาตรานั้น (เบราว์เซอร์บนคอมเปิดตรงหน้า บางแอปบนมือถือเปิดหน้าแรก)
String lawPageUrl(DataSource source, int page) => '${source.url}#page=$page';

Future<void> _openUrl(BuildContext context, String url) async {
  final opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('เปิดลิงก์ไม่ได้: $url', 'Could not open link: $url'))),
    );
  }
}

/// ชื่อมาตรา + ปุ่ม "อ่านตัวบท": เปิดตัวบทจริงของมาตรานั้นในแอป พร้อมลิงก์ไฟล์ทางการตรงหน้า
class LawSectionLabel extends StatelessWidget {
  final String section;
  final double fontSize;

  const LawSectionLabel(this.section, {super.key, this.fontSize = 14});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final source = actFor(section);
    final label = Text(
      section,
      style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: primary),
    );
    if (source == null) return label;

    final texts = lawTextsFor(section);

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
          icon: Icon(texts.isEmpty ? Icons.open_in_new : Icons.menu_book_outlined, size: 14),
          label: Text(context.tr('อ่านตัวบท', 'Read the law')),
          onPressed: texts.isEmpty
              ? () => _openUrl(context, source.url)
              : () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    showDragHandle: true,
                    builder: (_) => LawTextSheet(section: section, source: source, texts: texts),
                  ),
        ),
      ],
    );
  }
}

/// แผ่นล่างแสดงตัวบทจริงของแต่ละมาตรา
class LawTextSheet extends StatelessWidget {
  final String section;
  final DataSource source;
  final List<(String, LawSectionText)> texts;

  const LawTextSheet({
    super.key,
    required this.section,
    required this.source,
    required this.texts,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = TextStyle(fontSize: 13, color: scheme.onSurfaceVariant);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      // มีไม่กี่มาตราต่อแผ่น สร้างทั้งหมดทีเดียว (ไม่ใช้ ListView แบบโหลดทีละส่วน)
      builder: (context, controller) => SingleChildScrollView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text(
            source.name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr(
              'ตัวบทคัดจากไฟล์ทางการ ไม่ได้สรุปหรือแก้ถ้อยคำ',
              'Official wording copied from the government file, in Thai.',
            ),
            style: muted,
          ),
          for (final (number, law) in texts) ...[
            const Divider(height: 32),
            Text(
              context.tr('มาตรา $number', 'Section $number'),
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: scheme.primary),
            ),
            if (law.note != null) ...[
              const SizedBox(height: 2),
              Text(law.note!, style: muted.copyWith(fontStyle: FontStyle.italic)),
            ],
            const SizedBox(height: 8),
            SelectableText(law.text, style: const TextStyle(height: 1.6)),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(context.tr(
                  'เปิดไฟล์ทางการ หน้า ${law.page}',
                  'Open the official file, page ${law.page}',
                )),
                onPressed: () => _openUrl(context, lawPageUrl(source, law.page)),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            context.tr(
              'ข้อมูลเพื่อการเรียนรู้ ไม่ใช่คำปรึกษาทางกฎหมาย',
              'For learning only. This is not legal advice.',
            ),
            style: muted,
          ),
        ],
        ),
      ),
    );
  }
}
