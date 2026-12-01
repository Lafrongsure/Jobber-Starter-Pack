import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import 'package:flutter/services.dart';

import '../domain/email_template.dart';

class EmailTemplateDetailPage extends StatefulWidget {
  final EmailTemplate template;

  const EmailTemplateDetailPage({
    super.key,
    required this.template,
  });

  @override
  State<EmailTemplateDetailPage> createState() =>
      _EmailTemplateDetailPageState();
}

class _EmailTemplateDetailPageState
    extends State<EmailTemplateDetailPage> {
  bool isEnglish = false;

  /// เก็บ controller แยกตามชื่อช่อง (ไทยและอังกฤษใช้ชื่อช่องต่างกัน)
  final Map<String, TextEditingController> controllers = {};

  EmailContent get content => isEnglish
      ? widget.template.english
      : widget.template.thai;

  TextEditingController _controllerFor(String name) {
    return controllers.putIfAbsent(
      name,
      () => TextEditingController(),
    );
  }

  EmailContent get filledContent {
    final values = <String, String>{
      for (final entry in controllers.entries)
        entry.key: entry.value.text,
    };

    return content.fill(values);
  }

  Future<void> _copy(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('คัดลอก$labelแล้ว ✅'),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final placeholders = content.placeholders;
    final filled = filledContent;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.template.title),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                value: false,
                label: Text('ภาษาไทย'),
              ),
              ButtonSegment(
                value: true,
                label: Text('English'),
              ),
            ],
            selected: {isEnglish},
            onSelectionChanged: (selection) {
              setState(() {
                isEnglish = selection.first;
              });
            },
          ),
          const SizedBox(height: 24),
          const Text(
            'กรอกข้อมูล',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'ช่องที่ไม่กรอกจะแสดงเป็น [ชื่อช่อง] ในอีเมล',
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          for (final name in placeholders)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: _controllerFor(name),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: name,
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'ตัวอย่างอีเมล',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () => _copy(filled.subject, 'หัวเรื่อง'),
                icon: const Icon(Icons.copy, size: 18),
                label: const Text('หัวเรื่อง'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEnglish ? 'Subject:' : 'หัวเรื่อง:',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SelectableText(
                    filled.subject,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 24),
                  SelectableText(
                    filled.body,
                    style: const TextStyle(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _copy(filled.body, 'เนื้อหาอีเมล'),
              icon: const Icon(Icons.copy),
              label: Text(context.tr('คัดลอกเนื้อหาอีเมล', 'Copy email body')),
            ),
          ),
          if (widget.template.tips.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '💡 เคล็ดลับ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final tip in widget.template.tips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('• $tip'),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
