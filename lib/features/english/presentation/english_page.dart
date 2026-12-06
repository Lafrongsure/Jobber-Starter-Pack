import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/thai_content_notice.dart';
import 'package:flutter/services.dart';

class EnglishPage extends StatefulWidget {
  const EnglishPage({super.key});

  @override
  State<EnglishPage> createState() => _EnglishPageState();
}

class _EnglishPageState extends State<EnglishPage> {
  int selectedCategory = 0;

  final categories = [
    'สมัครงาน',
    'สัมภาษณ์',
    'การทำงาน',
    'Email',
  ];

  final phrases = [
    [
      {
        'english': 'I am interested in applying for this position.',
        'thai': 'ฉันสนใจสมัครตำแหน่งนี้',
      },
      {
        'english': 'Please find my resume attached.',
        'thai': 'กรุณาดูเรซูเม่ของฉันที่แนบมาด้วย',
      },
      {
        'english': 'I would like to apply for this position.',
        'thai': 'ฉันต้องการสมัครตำแหน่งนี้',
      },
      {
        'english': 'I look forward to hearing from you.',
        'thai': 'ฉันหวังว่าจะได้รับการติดต่อกลับจากคุณ',
      },
    ],
    [
      {
        'english': 'Tell me about yourself.',
        'thai': 'ช่วยเล่าเกี่ยวกับตัวคุณให้ฟังหน่อย',
      },
      {
        'english': 'What are your strengths?',
        'thai': 'จุดแข็งของคุณคืออะไร',
      },
      {
        'english': 'Why should we hire you?',
        'thai': 'ทำไมเราควรรับคุณเข้าทำงาน',
      },
      {
        'english': 'I am willing to learn new things.',
        'thai': 'ฉันพร้อมที่จะเรียนรู้สิ่งใหม่ ๆ',
      },
    ],
    [
      {
        'english': 'Could you please help me with this task?',
        'thai': 'ช่วยฉันทำงานนี้หน่อยได้ไหม',
      },
      {
        'english': 'I have completed the task.',
        'thai': 'ฉันทำงานนี้เสร็จแล้ว',
      },
      {
        'english': 'I will get back to you shortly.',
        'thai': 'เดี๋ยวฉันจะกลับมาตอบให้เร็วที่สุด',
      },
      {
        'english': 'Could you please clarify this point?',
        'thai': 'ช่วยอธิบายประเด็นนี้เพิ่มเติมได้ไหม',
      },
    ],
    [
      {
        'english': 'Please let me know if you have any questions.',
        'thai': 'หากมีคำถาม สามารถแจ้งฉันได้เลย',
      },
      {
        'english': 'I have attached the document for your review.',
        'thai': 'ฉันได้แนบเอกสารมาเพื่อให้คุณตรวจสอบ',
      },
      {
        'english': 'Thank you for your time and consideration.',
        'thai': 'ขอบคุณสำหรับเวลาและการพิจารณาของคุณ',
      },
      {
        'english': 'I look forward to your response.',
        'thai': 'ฉันหวังว่าจะได้รับการตอบกลับจากคุณ',
      },
    ],
  ];

  void copyPhrase(String text) {
    Clipboard.setData(
      ClipboardData(text: text),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'คัดลอกประโยคแล้ว',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentPhrases =
        phrases[selectedCategory];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('ภาษาอังกฤษในที่ทำงาน', 'English at work'),
        ),
        centerTitle: true,
      ),
      body: ThaiContentNotice(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'ภาษาอังกฤษในการทำงาน',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'รวมประโยคภาษาอังกฤษที่ใช้ได้จริงสำหรับการทำงาน',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'เลือกหมวดหมู่',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected =
                      selectedCategory == index;

                  return Padding(
                    padding:
                        const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        categories[index],
                      ),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            ...currentPhrases.map(
              (phrase) => _buildPhraseCard(
                english: phrase['english']!,
                thai: phrase['thai']!,
              ),
            ),

            const SizedBox(height: 16),

            _buildTip(),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildPhraseCard({
    required String english,
    required String thai,
  }) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    english,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    copyPhrase(english);
                  },
                  icon: const Icon(
                    Icons.copy,
                  ),
                  tooltip: 'Copy',
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              thai,
              style: TextStyle(
                fontSize: 15,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTip() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'เทคนิคใช้ภาษาอังกฤษในการทำงาน',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.chat,
              text:
                  'ใช้ประโยคสั้นและชัดเจน ไม่จำเป็นต้องใช้คำศัพท์ยาก',
            ),

            _TipItem(
              icon: Icons.sentiment_satisfied_alt,
              text:
                  'ใช้คำว่า Please และ Thank you เพื่อให้การสื่อสารสุภาพขึ้น',
            ),

            _TipItem(
              icon: Icons.menu_book,
              text:
                  'จดประโยคที่ใช้บ่อยและฝึกใช้ซ้ำจนเกิดความคุ้นเคย',
            ),

            _TipItem(
              icon: Icons.work,
              text:
                  'เลือกใช้ประโยคให้เหมาะกับสถานการณ์ เช่น Email, Meeting หรือการสัมภาษณ์',
            ),
          ],
        ),
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TipItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}