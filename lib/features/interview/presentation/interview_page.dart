import 'package:flutter/material.dart';

import '../../../shared/widgets/ask_ai_button.dart';

import '../domain/interview_questions.dart';

class InterviewPage extends StatefulWidget {
  const InterviewPage({super.key});

  @override
  State<InterviewPage> createState() => _InterviewPageState();
}

class _InterviewPageState extends State<InterviewPage> {
  int selected = 0;
  bool showEnglish = false;

  void _practiceWithAi(CareerField field, InterviewQuestion question) {
    Navigator.pushNamed(
      context,
      '/ai',
      arguments: {
        'topic': 'interview',
        'message':
            'ช่วยจำลองสัมภาษณ์งานสาย ${field.name} หน่อย '
            'ถามฉันว่า "${showEnglish ? question.english : question.thai}" '
            'แล้วรอฉันตอบ จากนั้นติชมคำตอบและบอกวิธีตอบให้ดีขึ้น',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final field = careerFields[selected];

    return Scaffold(
      appBar: AppBar(
        title: const Text('คำถามสัมภาษณ์งาน'),
        centerTitle: true,
        actions: [
          const AskAiButton(topic: 'interview'),
          TextButton(
            onPressed: () => setState(() => showEnglish = !showEnglish),
            child: Text(showEnglish ? 'TH' : 'EN'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'เลือกสายงาน 🎤',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < careerFields.length; i++)
                ChoiceChip(
                  label: Text(
                    '${careerFields[i].emoji} ${careerFields[i].name}',
                  ),
                  selected: selected == i,
                  onSelected: (_) => setState(() => selected = i),
                ),
            ],
          ),
          const SizedBox(height: 20),
          for (var i = 0; i < field.questions.length; i++)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    radius: 14,
                    child: Text('${i + 1}'),
                  ),
                  title: Text(
                    showEnglish
                        ? field.questions[i].english
                        : field.questions[i].thai,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    showEnglish
                        ? field.questions[i].thai
                        : field.questions[i].english,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '💡 ${field.questions[i].tip}',
                      style: const TextStyle(height: 1.5),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _practiceWithAi(field, field.questions[i]),
                      icon: const Icon(Icons.smart_toy_outlined, size: 18),
                      label: const Text('ฝึกตอบกับ AI'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
