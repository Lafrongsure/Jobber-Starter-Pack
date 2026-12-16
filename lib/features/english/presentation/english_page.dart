import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/thai_content_notice.dart';

/// 1 ประโยค: อังกฤษ + ความหมายไทย + พูดแบบอื่น (สุภาพกว่า / เป็นกันเอง)
class _Phrase {
  final String english;
  final String thai;

  /// สุภาพกว่า ใช้กับหัวหน้า ลูกค้า หรือคนที่ยังไม่สนิท
  final String formal;

  /// เป็นกันเอง ใช้กับเพื่อนร่วมทีม
  final String casual;

  const _Phrase(this.english, this.thai, this.formal, this.casual);
}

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
    _Phrase("Hi everyone, I'm [name]. I just joined the [team] team as a [role].",
        'สวัสดีทุกคน ฉันชื่อ [ชื่อ] เพิ่งเข้ามาทำงานในทีม [ทีม] ตำแหน่ง [ตำแหน่ง]',
        "Good morning, everyone. My name is [name], and I've recently joined the [team] team as a [role].",
        "Hey all, I'm [name]. New on the [team] team!"),
    _Phrase("Nice to meet you. I'm looking forward to working with you.",
        'ยินดีที่ได้รู้จัก ตั้งตารอที่จะได้ทำงานด้วยกัน',
        "It's a pleasure to meet you. I look forward to working with you.",
        'Great to meet you! Excited to work together.'),
    _Phrase('I just graduated from [university], where I studied [major].',
        'เพิ่งเรียนจบจาก [มหาวิทยาลัย] สาขา [สาขา]',
        'I recently graduated from [university] with a degree in [major].',
        'I just finished uni at [university]. I studied [major].'),
    _Phrase('Who should I ask if I have questions about [topic]?',
        'ถ้ามีคำถามเรื่อง [เรื่อง] ควรถามใคร',
        'Could you tell me who I should contact regarding [topic]?',
        "Who's the best person to ask about [topic]?"),
    _Phrase("Please let me know if there's anything I can help with.",
        'ถ้ามีอะไรให้ช่วย บอกได้เลยนะ',
        'Please do not hesitate to let me know if I can be of any help.',
        'Shout if you need a hand with anything!'),
  ]),
  _Situation(Icons.groups_outlined, 'ในที่ประชุม', 'In meetings', [
    _Phrase('Could I add something here?', 'ขอเสริมตรงนี้หน่อยได้ไหม',
        'If I may, I would like to add a point here.',
        'Can I jump in here?'),
    _Phrase("I agree with [name]'s point.", 'เห็นด้วยกับที่ [ชื่อ] พูด',
        "I completely agree with what [name] said.",
        "Yeah, I'm with [name] on that."),
    _Phrase('I see it a bit differently. What if we try [idea]?',
        'ฉันมองต่างนิดหน่อย ถ้าเราลองทำ [ไอเดีย] ล่ะ',
        'I understand your point, but I see it slightly differently. Would it be possible to try [idea]?',
        'Hmm, not sure about that. How about [idea]?'),
    _Phrase('Just to confirm, the deadline is [day], right?', 'ขอทวนนะ กำหนดส่งคือ [วัน] ใช่ไหม',
        'Could I just confirm that the deadline is [day]?',
        'So, due [day], yeah?'),
    _Phrase("I'll take care of that and update everyone by [day].",
        'ฉันจัดการเรื่องนี้เอง แล้วจะอัปเดตทุกคนภายใน [วัน]',
        'I will take responsibility for this and provide an update by [day].',
        "I'll sort it out and let you all know by [day]."),
    _Phrase('Could you share the slides after the meeting?', 'ส่งสไลด์ให้หลังประชุมได้ไหม',
        'Would you mind sharing the slides after the meeting?',
        'Can you send the slides after?'),
  ]),
  _Situation(Icons.help_outline, 'ฟังไม่ทัน / ไม่เข้าใจ', "When you don't understand", [
    _Phrase('Sorry, could you say that again?', 'ขอโทษนะ พูดอีกครั้งได้ไหม',
        "I'm sorry, would you mind repeating that?",
        'Sorry, say that again?'),
    _Phrase('Could you speak a little more slowly, please?', 'พูดช้าลงอีกนิดได้ไหม',
        'Would you mind speaking a little more slowly, please?',
        'Can you slow down a bit?'),
    _Phrase("Sorry, I'm not sure I understand. Do you mean [meaning]?",
        'ขอโทษ ไม่แน่ใจว่าเข้าใจถูก หมายถึง [ความหมาย] ใช่ไหม',
        "I'm sorry, I'm not quite sure I follow. Are you saying that [meaning]?",
        'Wait, you mean [meaning]?'),
    _Phrase('What does [word] mean?', 'คำว่า [คำ] แปลว่าอะไร',
        'Could you explain what [word] means?',
        "What's [word]?"),
    _Phrase("Let me make sure I got this right. You'd like me to [task], right?",
        'ขอทวนให้แน่ใจนะ อยากให้ฉัน [งาน] ใช่ไหม',
        'Just to make sure I understand correctly, you would like me to [task]. Is that right?',
        'So I need to [task], right?'),
    _Phrase('Could you give me an example?', 'ช่วยยกตัวอย่างให้หน่อยได้ไหม',
        'Would you be able to give me an example?',
        'Got an example?'),
  ]),
  _Situation(Icons.chat_bubble_outline, 'แชตกับหัวหน้าและทีม', 'Chat (Slack, Teams, LINE)', [
    _Phrase('Hi [name], do you have a minute?', 'สวัสดี [ชื่อ] ว่างสักครู่ไหม',
        'Hi [name], would you have a few minutes to discuss [topic]?',
        'Hey [name], got a sec?'),
    _Phrase('Quick question: where can I find [file]?', 'ขอถามหน่อย หา [ไฟล์] ได้ที่ไหน',
        'Could you please let me know where I can find [file]?',
        'Where can I find [file]?'),
    _Phrase('Noted, thanks!', 'รับทราบ ขอบคุณ',
        'Thank you, I have noted this.',
        'Got it, thanks!'),
    _Phrase("On it. I'll send it by [time].", 'กำลังทำ จะส่งภายใน [เวลา]',
        "I'm working on it now and will send it to you by [time].",
        'On it! By [time].'),
    _Phrase('Sorry for the late reply.', 'ขอโทษที่ตอบช้า',
        'Apologies for the delayed response.',
        'Sorry, just saw this!'),
    _Phrase("I'm running a bit late. I'll be there in [minutes] minutes.",
        'ไปช้านิดหน่อย อีก [นาที] นาทีถึง',
        'I apologise, I am running a little late and will arrive in about [minutes] minutes.',
        'Running late, there in [minutes]!'),
  ]),
  _Situation(Icons.videocam_outlined, 'โทรศัพท์ / วิดีโอคอล', 'Phone and video calls', [
    _Phrase('Hello, this is [name] from [company]. May I speak to [name]?',
        'สวัสดีค่ะ/ครับ [ชื่อ] จาก [บริษัท] ขอสายคุณ [ชื่อ] ได้ไหม',
        'Good afternoon, my name is [name], calling from [company]. Could I please speak with [name]?',
        "Hi, it's [name] from [company]. Is [name] there?"),
    _Phrase('Can you hear me okay?', 'ได้ยินชัดไหม',
        'Could you let me know if you can hear me clearly?',
        'Can you hear me?'),
    _Phrase("I think you're on mute.", 'น่าจะปิดไมค์อยู่นะ',
        'I believe your microphone may be muted.',
        "You're muted!"),
    _Phrase("Sorry, you're breaking up. Could you repeat that?", 'ขอโทษ เสียงขาดๆ พูดอีกทีได้ไหม',
        "I'm sorry, the connection is unclear. Would you mind repeating that?",
        "Sorry, you cut out. What was that?"),
    _Phrase('Let me share my screen.', 'ขอแชร์หน้าจอนะ',
        'If it helps, I can share my screen.',
        "I'll share my screen."),
    _Phrase("I'll send a follow-up email with the details.", 'เดี๋ยวจะส่งอีเมลสรุปรายละเอียดตามไป',
        'I will send you a follow-up email summarising the details.',
        "I'll email you the details."),
  ]),
  _Situation(Icons.task_alt, 'อัปเดตงาน / ขอความช่วยเหลือ', 'Updates and asking for help', [
    _Phrase('Could you help me with this when you have time?', 'ว่างเมื่อไรช่วยดูเรื่องนี้ให้หน่อยได้ไหม',
        'When you have a moment, would you be able to help me with this?',
        'Could you give me a hand with this later?'),
    _Phrase("I've finished [task]. What should I work on next?", 'ทำ [งาน] เสร็จแล้ว ต่อไปควรทำอะไร',
        'I have completed [task]. Could you let me know what I should focus on next?',
        "[task] is done! What's next?"),
    _Phrase("I'm stuck on [task]. Could you take a look?", 'ติดอยู่ที่ [งาน] ช่วยดูให้หน่อยได้ไหม',
        "I'm having some difficulty with [task]. Would you mind taking a look?",
        "I'm stuck on [task]. Can you check?"),
    _Phrase('I need a bit more time. Could I send it [time]?', 'ขอเวลาเพิ่มอีกนิด ส่ง [เวลา] ได้ไหม',
        'Would it be possible to have a little more time? I can send it [time].',
        'Can I send it [time] instead?'),
    _Phrase("I made a mistake in [file]. I've fixed it now.", 'ฉันทำ [ไฟล์] ผิดไป ตอนนี้แก้แล้ว',
        'I would like to let you know that I made an error in [file]. It has now been corrected.',
        'Oops, there was a mistake in [file]. Fixed now!'),
    _Phrase('Thanks for your help. I really appreciate it.', 'ขอบคุณที่ช่วยนะ ซาบซึ้งมาก',
        'Thank you very much for your help. I truly appreciate it.',
        'Thanks a lot, you saved me!'),
  ]),
  _Situation(Icons.mic_none, 'สัมภาษณ์งาน', 'Job interviews', [
    _Phrase("I'm [name], a recent [major] graduate from [university].",
        'ฉันชื่อ [ชื่อ] เพิ่งจบ [สาขา] จาก [มหาวิทยาลัย]',
        'My name is [name]. I recently graduated from [university] with a degree in [major].',
        "Hi, I'm [name]. I just graduated in [major] from [university]."),
    _Phrase("I'm interested in this role because [reason].", 'สนใจตำแหน่งนี้เพราะ [เหตุผล]',
        'What attracts me to this position is [reason].',
        'I really want this job because [reason].'),
    _Phrase('One project I am proud of is [project], where I [what you did].',
        'โปรเจกต์ที่ภูมิใจคือ [โปรเจกต์] ซึ่งฉันได้ [สิ่งที่ทำ]',
        'A project I am particularly proud of is [project], in which I [what you did].',
        'My favourite project was [project]. I [what you did].'),
    _Phrase("That's a good question. Let me think for a moment.", 'เป็นคำถามที่ดี ขอคิดสักครู่นะ',
        "That's an interesting question. May I take a moment to think about it?",
        'Good question, give me a second.'),
    _Phrase('Could you tell me more about the team I would work with?',
        'เล่าเรื่องทีมที่จะได้ทำงานด้วยให้ฟังหน่อยได้ไหม',
        'Could you tell me a little more about the team I would be working with?',
        "What's the team like?"),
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
                    'ทุกประโยคมีแบบสุภาพกว่าและแบบเป็นกันเองให้เลือก คำใน [ ] ให้เปลี่ยนเป็นของคุณเอง',
                'Short phrases for meetings, calls, team chat and when you miss something. '
                    'Every phrase has a more formal and a casual version. Replace the words in [ ] with your own.',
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
            for (var i = 0; i < situation.phrases.length; i++)
              _PhraseCard(
                // key ผูกกับหมวด: เปลี่ยนหมวดแล้วการ์ดแรกกางใหม่
                key: ValueKey('$selected-$i'),
                phrase: situation.phrases[i],
                onCopy: _copy,
                initiallyOpen: i == 0,
              ),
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

class _PhraseCard extends StatefulWidget {
  final _Phrase phrase;
  final void Function(String text) onCopy;

  /// การ์ดแรกของแต่ละหมวดกางไว้ให้เห็นว่ามีแบบอื่นด้วย
  final bool initiallyOpen;

  const _PhraseCard({
    super.key,
    required this.phrase,
    required this.onCopy,
    this.initiallyOpen = false,
  });

  @override
  State<_PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<_PhraseCard> {
  late bool open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final phrase = widget.phrase;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 4, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        phrase.english,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        phrase.thai,
                        style: TextStyle(color: scheme.onSurfaceVariant, height: 1.4),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => widget.onCopy(phrase.english),
                  icon: const Icon(Icons.copy, size: 20),
                  tooltip: context.tr('คัดลอก', 'Copy'),
                ),
              ],
            ),
            if (open) ...[
              const Divider(height: 24),
              _Variant(
                label: context.tr('สุภาพกว่า: กับหัวหน้า ลูกค้า', 'More formal: managers, clients'),
                text: phrase.formal,
                onCopy: widget.onCopy,
              ),
              _Variant(
                label: context.tr('เป็นกันเอง: กับเพื่อนร่วมทีม', 'Casual: teammates'),
                text: phrase.casual,
                onCopy: widget.onCopy,
              ),
            ],
            TextButton.icon(
              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 0)),
              onPressed: () => setState(() => open = !open),
              icon: Icon(open ? Icons.expand_less : Icons.expand_more, size: 20),
              label: Text(open
                  ? context.tr('ซ่อนแบบอื่น', 'Hide other versions')
                  : context.tr('ดูแบบสุภาพกว่า / เป็นกันเอง', 'See formal / casual versions')),
            ),
          ],
        ),
      ),
    );
  }
}

class _Variant extends StatelessWidget {
  final String label;
  final String text;
  final void Function(String text) onCopy;

  const _Variant({required this.label, required this.text, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant)),
                const SizedBox(height: 2),
                Text(text, style: const TextStyle(fontSize: 15, height: 1.4)),
              ],
            ),
          ),
          IconButton(
            onPressed: () => onCopy(text),
            icon: const Icon(Icons.copy, size: 18),
            tooltip: context.tr('คัดลอก', 'Copy'),
          ),
        ],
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
