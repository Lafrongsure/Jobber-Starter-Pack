import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../domain/email_template.dart';
import '../domain/email_templates_data.dart';
import 'email_template_detail_page.dart';

class EmailTemplatesPage extends StatefulWidget {
  const EmailTemplatesPage({super.key});

  @override
  State<EmailTemplatesPage> createState() =>
      _EmailTemplatesPageState();
}

class _EmailTemplatesPageState
    extends State<EmailTemplatesPage> {
  EmailCategory? selectedCategory;
  String query = '';

  List<EmailTemplate> get filteredTemplates {
    final q = query.trim().toLowerCase();

    return emailTemplates.where((template) {
      final matchCategory = selectedCategory == null ||
          template.category == selectedCategory;

      final matchQuery = q.isEmpty ||
          template.title.toLowerCase().contains(q) ||
          template.description.toLowerCase().contains(q) ||
          template.english.subject.toLowerCase().contains(q);

      return matchCategory && matchQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final templates = filteredTemplates;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('อีเมลงาน', 'Work emails')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.tr('เขียนอีเมลงานให้เป็น', 'Write work emails with confidence'),
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('เลือกแบบ กรอกข้อมูล แล้วกดเปิดในแอปอีเมลหรือคัดลอกไปใช้ '
            'มีทั้งภาษาไทยและอังกฤษ', 'Pick a template, fill it in, then open it in your mail app or copy it. Thai and English versions available.'),
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: ListTile(
              leading: Icon(Icons.menu_book_outlined, color: Theme.of(context).colorScheme.primary),
              title: Text(context.tr('มารยาทอีเมล', 'Email etiquette')),
              subtitle: Text(context.tr('CC กับ BCC, Reply all, หัวเรื่อง, ลายเซ็น', 'CC vs BCC, Reply all, subject lines, signatures')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, '/email-etiquette'),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            onChanged: (value) {
              setState(() {
                query = value;
              });
            },
            decoration: InputDecoration(
              hintText: context.tr('ค้นหา เช่น ลาป่วย, follow up', 'Search e.g. sick leave, follow up'),
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildChip(null, context.tr('ทั้งหมด', 'All')),
                for (final category in EmailCategory.values)
                  _buildChip(category, context.tr(category.label, category.labelEn)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (templates.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: Center(
                child: Text(
                  context.tr('ไม่พบ template ที่ค้นหา', 'No templates found'),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          for (final template in templates)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: CircleAvatar(
                  backgroundColor:
                      Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    _iconFor(template.category),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(
                  template.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(template.description),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          EmailTemplateDetailPage(
                        template: template,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildChip(
    EmailCategory? category,
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selectedCategory == category,
        onSelected: (_) {
          setState(() {
            selectedCategory = category;
          });
        },
      ),
    );
  }

  IconData _iconFor(EmailCategory category) {
    switch (category) {
      case EmailCategory.leave:
        return Icons.event_busy;
      case EmailCategory.work:
        return Icons.work_outline;
      case EmailCategory.job:
        return Icons.badge_outlined;
      case EmailCategory.career:
        return Icons.trending_up;
    }
  }
}
