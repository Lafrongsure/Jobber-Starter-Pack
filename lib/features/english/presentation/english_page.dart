import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/thai_content_notice.dart';

/// 1 ประโยค: อังกฤษ + ความหมายไทย
typedef _Phrase = (String english, String thai);

/// 1 หมวดสถานการณ์
class _Situation {
  final IconData icon;
  final String title;
  final String titleEn;
  final List<_Phrase> phrases;

  const _Situation(this.icon, this.title, this.titleEn, this.phrases);
}

/// ประโยคภาษาอังกฤษสำหรับ "พูดและแชต" ในที่ทำงาน
/// (การเขียนอีเมลอยู่ที่หน้าอีเมลงาน) คำใน [ ] ให้เปลี่ยนเป็นของตัวเอง
const _situations = [
  _Situation(Icons.waving_hand_outlined, 'แนะนำตัวกับทีม', 'Meeting your team', [
    ("Hi everyone, I'm [name]. I just joined the [team] team as a [role].",
        'สวัสดีทุกคน ฉันชื่อ [ชื่อ] เพิ่งเข้ามาทำงานในทีม [ทีม] ตำแหน่ง [ตำแหน่ง]'),
    ("Nice to meet you. I'm looking forward to working with you.",
        'ยินดีที่ได้รู้จัก ตั้งตารอที่จะได้ทำงานด้วยกัน'),
    ('I just graduated from [university], where I studied [major].',
        'เพิ่งเรียนจบจาก [มหาวิทยาลัย] สาขา [สาขา]'),
    ('Who should I ask if I have questions about [topic]?',
        'ถ้ามีคำถามเรื่อง [เรื่อง] ควรถามใคร'),
    ("Please let me know if there's anything I can help with.",
        'ถ้ามีอะไรให้ช่วย บอกได้เลยนะ'),
  ]),
  _Situation(Icons.groups_outlined, 'ในที่ประชุม', 'In meetings', [
    ('Could I add something here?', 'ขอเสริมตรงนี้หน่อยได้ไหม'),
    ("I agree with [name]'s point.", 'เห็นด้วยกับที่ [ชื่อ] พูด'),
    ('I see it a bit differently. What if we try [idea]?',
        'ฉันมองต่างนิดหน่อย ถ้าเราลองทำ [ไอเดีย] ล่ะ'),
    ('Just to confirm, the deadline is [day], right?', 'ขอทวนนะ กำหนดส่งคือ [วัน] ใช่ไหม'),
    ("I'll take care of that and update everyone by [day].",
        'ฉันจัดการเรื่องนี้เอง แล้วจะอัปเดตทุกคนภายใน [วัน]'),
    ('Could you share the slides after the meeting?', 'ส่งสไลด์ให้หลังประชุมได้ไหม'),
  ]),
  _Situation(Icons.help_outline, 'ฟังไม่ทัน / ไม่เข้าใจ', "When you don't understand", [
    ('Sorry, could you say that again?', 'ขอโทษนะ พูดอีกครั้งได้ไหม'),
    ('Could you speak a little more slowly, please?', 'พูดช้าลงอีกนิดได้ไหม'),
    ("Sorry, I'm not sure I understand. Do you mean [meaning]?",
        'ขอโทษ ไม่แน่ใจว่าเข้าใจถูก หมายถึง [ความหมาย] ใช่ไหม'),
    ('What does [word] mean?', 'คำว่า [คำ] แปลว่าอะไร'),
    ("Let me make sure I got this right. You'd like me to [task], right?",
        'ขอทวนให้แน่ใจนะ อยากให้ฉัน [งาน] ใช่ไหม'),
    ('Could you give me an example?', 'ช่วยยกตัวอย่างให้หน่อยได้ไหม'),
  ]),
  _Situation(Icons.chat_bubble_outline, 'แชตกับหัวหน้าและทีม', 'Chat (Slack, Teams, LINE)', [
    ('Hi [name], do you have a minute?', 'สวัสดี [ชื่อ] ว่างสักครู่ไหม'),
    ('Quick question: where can I find [file]?', 'ขอถามหน่อย หา [ไฟล์] ได้ที่ไหน'),
    ('Noted, thanks!', 'รับทราบ ขอบคุณ'),
    ("On it. I'll send it by [time].", 'กำลังทำ จะส่งภายใน [เวลา]'),
    ('Sorry for the late reply.', 'ขอโทษที่ตอบช้า'),
    ("I'm running a bit late. I'll be there in [minutes] minutes.",
        'ไปช้านิดหน่อย อีก [นาที] นาทีถึง'),
  ]),
  _Situation(Icons.videocam_outlined, 'โทรศัพท์ / วิดีโอคอล', 'Phone and video calls', [
    ('Hello, this is [name] from [company]. May I speak to [name]?',
        'สวัสดีค่ะ/ครับ [ชื่อ] จาก [บริษัท] ขอสายคุณ [ชื่อ] ได้ไหม'),
    ('Can you hear me okay?', 'ได้ยินชัดไหม'),
    ("I think you're on mute.", 'น่าจะปิดไมค์อยู่นะ'),
    ("Sorry, you're breaking up. Could you repeat that?", 'ขอโทษ เสียงขาดๆ พูดอีกทีได้ไหม'),
    ('Let me share my screen.', 'ขอแชร์หน้าจอนะ'),
    ("I'll send a follow-up email with the details.", 'เดี๋ยวจะส่งอีเมลสรุปรายละเอียดตามไป'),
  ]),
  _Situation(Icons.task_alt, 'อัปเดตงาน / ขอความช่วยเหลือ', 'Updates and asking for help', [
    ('Could you help me with this when you have time?', 'ว่างเมื่อไรช่วยดูเรื่องนี้ให้หน่อยได้ไหม'),
    ("I've finished [task]. What should I work on next?", 'ทำ [งาน] เสร็จแล้ว ต่อไปควรทำอะไร'),
    ("I'm stuck on [task]. Could you take a look?", 'ติดอยู่ที่ [งาน] ช่วยดูให้หน่อยได้ไหม'),
    ('I need a bit more time. Could I send it [time]?', 'ขอเวลาเพิ่มอีกนิด ส่ง [เวลา] ได้ไหม'),
    ("I made a mistake in [file]. I've fixed it now.", 'ฉันทำ [ไฟล์] ผิดไป ตอนนี้แก้แล้ว'),
    ('Thanks for your help. I really appreciate it.', 'ขอบคุณที่ช่วยนะ ซาบซึ้งมาก'),
  ]),
  _Situation(Icons.mic_none, 'สัมภาษณ์งาน', 'Job interviews', [
    ("I'm [name], a recent [major] graduate from [university].",
        'ฉันชื่อ [ชื่อ] เพิ่งจบ [สาขา] จาก [มหาวิทยาลัย]'),
    ("I'm interested in this role because [reason].", 'สนใจตำแหน่งนี้เพราะ [เหตุผล]'),
    ('One project I am proud of is [project], where I [what you did].',
        'โปรเจกต์ที่ภูมิใจคือ [โปรเจกต์] ซึ่งฉันได้ [สิ่งที่ทำ]'),
    ("That's a good question. Let me think for a moment.", 'เป็นคำถามที่ดี ขอคิดสักครู่นะ'),
    ('Could you tell me more about the team I would work with?',
        'เล่าเรื่องทีมที่จะได้ทำงานด้วยให้ฟังหน่อยได้ไหม'),
  ]),
];

class EnglishPage extends StatefulWidget {
  const EnglishPage({super.key});

  @override
  State<EnglishPage> createState() => _EnglishPageState();
}

class _EnglishPageState extends State<EnglishPage> {
  int selected = 0;

  void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('คัดลอกประโยคแล้ว', 'Phrase copied'))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final situation = _situations[selected];
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ภาษาอังกฤษในที่ทำงาน', 'English at work')),
        centerTitle: true,
      ),
      body: ThaiContentNotice(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              context.tr('พูดและแชตในที่ทำงาน', 'Speaking and chatting at work'),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              context.tr(
                'ประโยคสั้นๆ ใช้ตอนประชุม คุยโทรศัพท์ แชตกับทีม หรือตอนฟังไม่ทัน '
                    'คำใน [ ] ให้เปลี่ยนเป็นของคุณเอง',
                'Short phrases for meetings, calls, team chat and when you miss something. '
                    'Replace the words in [ ] with your own.',
              ),
              style: TextStyle(color: muted, height: 1.5),
            ),
            const SizedBox(height: 12),
            _LinkCard(
              icon: Icons.mail_outline,
              text: context.tr('อยากเขียนอีเมล? ไปที่อีเมลงาน มีแบบเต็มฉบับ 12 แบบ', 'Writing an email? Work emails has 12 full templates.'),
              route: '/email-templates',
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < _situations.length; i++)
                  ChoiceChip(
                    avatar: Icon(_situations[i].icon, size: 18),
                    label: Text(context.tr(_situations[i].title, _situations[i].titleEn)),
                    selected: selected == i,
                    onSelected: (_) => setState(() => selected = i),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            for (final phrase in situation.phrases)
              _PhraseCard(phrase: phrase, onCopy: () => _copy(phrase.$1)),
            if (situation.titleEn == 'Job interviews') ...[
              const SizedBox(height: 4),
              _LinkCard(
                icon: Icons.mic_none,
                text: context.tr('ฝึกตอบคำถามสัมภาษณ์แต่ละสายงาน', 'Practise interview questions by field'),
                route: '/interview',
              ),
            ],
            const SizedBox(height: 16),
            const _Tips(),
          ],
        ),
      ),
    );
  }
}

class _PhraseCard extends StatelessWidget {
  final _Phrase phrase;
  final VoidCallback onCopy;

  const _PhraseCard({required this.phrase, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 4, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    phrase.$1,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    phrase.$2,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onCopy,
              icon: const Icon(Icons.copy, size: 20),
              tooltip: context.tr('คัดลอก', 'Copy'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final String route;

  const _LinkCard({required this.icon, required this.text, required this.route});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.secondaryContainer,
      child: ListTile(
        leading: Icon(icon, color: scheme.primary),
        title: Text(text),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}

class _Tips extends StatelessWidget {
  const _Tips();

  @override
  Widget build(BuildContext context) {
    final tips = [
      (Icons.record_voice_over_outlined, context.tr(
        'ไม่ต้องพูดเร็วหรือสำเนียงเป๊ะ พูดช้าและชัดดีกว่า คนฟังเข้าใจง่ายกว่า',
        'You do not need to speak fast or sound native. Slow and clear is easier to follow.',
      )),
      (Icons.help_outline, context.tr(
        'ฟังไม่ทันให้ถามทันที ดีกว่าเดาแล้วทำงานผิด ทุกคนเคยถามแบบนี้',
        'If you miss something, ask straight away. It is better than guessing and getting it wrong.',
      )),
      (Icons.chat_bubble_outline, context.tr(
        'แชตงานพิมพ์สั้นได้ แต่ขึ้นต้นด้วย Hi [ชื่อ] และบอกเรื่องในข้อความเดียว ไม่ต้องส่ง "Hi" แล้วรอ',
        'Work chat can be short. Start with Hi [name] and say what you need in the same message.',
      )),
      (Icons.mic_off_outlined, context.tr(
        'ประชุมออนไลน์ ปิดไมค์ตอนไม่ได้พูด และเปิดกล้องถ้าทีมเปิดกัน',
        'In online meetings, mute when you are not speaking, and turn on your camera if the team does.',
      )),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('เคล็ดลับ', 'Tips'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            for (final (icon, text) in tips)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(child: Text(text, style: const TextStyle(height: 1.45))),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
