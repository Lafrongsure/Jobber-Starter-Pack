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
        content: Text(context.tr('คัดลอก$labelแล้ว', 'Copied $label')),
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
            segments: [
              ButtonSegment(
                value: false,
                label: Text(context.tr('ภาษาไทย', 'Thai')),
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
          Text(
            context.tr('กรอกข้อมูล', 'Fill in the details'),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr('ช่องที่ไม่กรอกจะแสดงเป็น [ชื่อช่อง] ในอีเมล', 'Blank fields show as [field name] in the email'),
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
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
              Expanded(
                child: Text(
                  context.tr('ตัวอย่างอีเมล', 'Email preview'),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () => _copy(filled.subject, context.tr('หัวเรื่อง', 'Subject')),
                icon: const Icon(Icons.copy, size: 18),
                label: Text(context.tr('หัวเรื่อง', 'Subject')),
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
                    isEnglish ? 'Subject:' : context.tr('หัวเรื่อง:', 'Subject:'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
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
              onPressed: () => _copy(filled.body, context.tr('เนื้อหาอีเมล', 'Email body')),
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
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('เคล็ดลับ', 'Tips'),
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
