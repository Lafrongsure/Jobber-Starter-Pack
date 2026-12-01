import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../domain/guide_data.dart';

class GlossaryPage extends StatefulWidget {
  const GlossaryPage({super.key});

  @override
  State<GlossaryPage> createState() => _GlossaryPageState();
}

class _GlossaryPageState extends State<GlossaryPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final terms = searchGlossary(query);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ศัพท์ที่ทำงาน', 'Workplace glossary')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'ค้นหา เช่น KPI, 50 ทวิ, ทดลองงาน',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          if (terms.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Center(
                child: Text(
                  'ไม่พบคำนี้',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
            ),
          for (final term in terms)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      term.term,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(term.meaning, style: const TextStyle(height: 1.5)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
