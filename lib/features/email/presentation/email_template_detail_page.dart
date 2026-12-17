import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../domain/email_template.dart';
import '../../../core/theme/status_colors.dart';

/// ช่องที่กรอกครั้งเดียวแล้วใช้ซ้ำกับอีเมลทุกแบบ (ชื่อ หัวหน้า เบอร์โทร ฯลฯ)
const rememberedEmailFields = {
  'ชื่อของคุณ',
  'ชื่อหัวหน้า',
  'เบอร์โทร',
  'ชื่อบริษัท',
  'ตำแหน่ง',
  'แผนก',
  'ชื่อผู้ดูแลงานแทน',
  'Your name',
  "Manager's name",
  'Phone number',
  'Company name',
  "Colleague's name",
};

/// ใช้คำแทนตัวแบบไหนในอีเมลภาษาไทย
enum ThaiPronoun {
  male('ผม', 'ครับ'),
  female('ดิฉัน', 'ค่ะ');

  final String pronoun;
  final String particle;

  const ThaiPronoun(this.pronoun, this.particle);

  /// แทนที่ "ดิฉัน/ผม" และ "ครับ/ค่ะ" ใน template
  String apply(String text) => text
      .replaceAll('ดิฉัน/ผม', pronoun)
      .replaceAll('ผม/ดิฉัน', pronoun)
      .replaceAll('ครับ/ค่ะ', particle)
      .replaceAll('ค่ะ/ครับ', particle);

  static bool needsChoice(String text) =>
      text.contains('ดิฉัน/ผม') ||
      text.contains('ผม/ดิฉัน') ||
      text.contains('ครับ/ค่ะ') ||
      text.contains('ค่ะ/ครับ');
}

/// ลิงก์เปิดแอปอีเมล (mailto) พร้อมผู้รับ หัวเรื่อง และเนื้อหา
/// เข้ารหัสเองด้วย encodeComponent: ถ้าใช้ queryParameters ช่องว่างจะกลายเป็น + ในบางแอป
Uri mailtoUri({required String to, required String subject, required String body}) {
  return Uri.parse(
    'mailto:${Uri.encodeComponent(to.trim()).replaceAll('%40', '@')}'
    '?subject=${Uri.encodeComponent(subject)}'
    '&body=${Uri.encodeComponent(body)}',
  );
}

/// ลิงก์เขียนอีเมลใน Gmail บนเว็บ (สำหรับคอมที่ไม่ได้ตั้งแอปอีเมลไว้)
Uri gmailComposeUri({required String to, required String subject, required String body}) {
  return Uri.https('mail.google.com', '/mail/', {
    'view': 'cm',
    'fs': '1',
    'to': to.trim(),
    'su': subject,
    'body': body,
  });
}

class EmailTemplateDetailPage extends StatefulWidget {
  final EmailTemplate template;

  const EmailTemplateDetailPage({
    super.key,
    required this.template,
  });

  @override
  State<EmailTemplateDetailPage> createState() => _EmailTemplateDetailPageState();
}

class _EmailTemplateDetailPageState extends State<EmailTemplateDetailPage> {
  static const _storageKey = 'email';
  static const _pronounKey = '__pronoun';

  bool isEnglish = false;
  ThaiPronoun? pronoun;

  /// เก็บ controller แยกตามชื่อช่อง (ไทยและอังกฤษใช้ชื่อช่องต่างกัน)
  final Map<String, TextEditingController> controllers = {};
  final recipient = TextEditingController();

  @override
  void initState() {
    super.initState();
    final saved = AppStorage.savedInputs[_storageKey] ?? const {};
    pronoun = ThaiPronoun.values.where((p) => p.name == saved[_pronounKey]).firstOrNull;
  }

  EmailContent get content => isEnglish ? widget.template.english : widget.template.thai;

  /// ค่าเริ่มต้นของช่องที่จำไว้ หรือดึงจากเรซูเม่ถ้ายังไม่เคยกรอก
  String _initialValue(String name) {
    final saved = AppStorage.savedInputs[_storageKey] ?? const {};
    final remembered = saved[name];
    if (remembered != null && remembered.isNotEmpty) return remembered;

    final resume = AppStorage.resume;
    if (resume == null) return '';
    return switch (name) {
      'Your name' => resume.fullName,
      'Phone number' || 'เบอร์โทร' => resume.phone,
      _ => '',
    };
  }

  TextEditingController _controllerFor(String name) {
    return controllers.putIfAbsent(
      name,
      () => TextEditingController(
        text: rememberedEmailFields.contains(name) ? _initialValue(name) : '',
      ),
    );
  }

  Future<void> _remember() async {
    final values = {
      for (final entry in controllers.entries)
        if (rememberedEmailFields.contains(entry.key) && entry.value.text.trim().isNotEmpty)
          entry.key: entry.value.text.trim(),
      if (pronoun != null) _pronounKey: pronoun!.name,
    };
    final previous = AppStorage.savedInputs[_storageKey] ?? const {};
    await AppStorage.saveInputs(_storageKey, {...previous, ...values});
  }

  EmailContent get filledContent {
    final values = <String, String>{
      for (final entry in controllers.entries) entry.key: entry.value.text,
    };
    final filled = content.fill(values);
    if (isEnglish || pronoun == null) return filled;
    return EmailContent(
      subject: pronoun!.apply(filled.subject),
      body: pronoun!.apply(filled.body),
    );
  }

  Future<void> _copy(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('คัดลอก$labelแล้ว', 'Copied $label'))),
    );
  }

  Future<void> _open(Uri uri) async {
    await _remember();
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr(
            'เปิดแอปอีเมลไม่ได้ ลองกด "เปิดใน Gmail" หรือคัดลอกไปวางแทน',
            'Could not open a mail app. Try "Open in Gmail" or copy and paste instead.',
          )),
        ),
      );
    }
  }

  @override
  void dispose() {
    _remember();
    for (final controller in controllers.values) {
      controller.dispose();
    }
    recipient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final placeholders = content.placeholders;
    final filled = filledContent;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final needsPronoun = !isEnglish && ThaiPronoun.needsChoice('${content.subject}\n${content.body}');
    final missing = filled.subject.contains('[') || filled.body.contains('[');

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
              ButtonSegment(value: false, label: Text(context.tr('ภาษาไทย', 'Thai'))),
              const ButtonSegment(value: true, label: Text('English')),
            ],
            selected: {isEnglish},
            onSelectionChanged: (selection) => setState(() => isEnglish = selection.first),
          ),
          if (needsPronoun) ...[
            const SizedBox(height: 20),
            Text(
              context.tr('ใช้คำแทนตัวว่า', 'Thai pronoun to use'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final option in ThaiPronoun.values)
                  ChoiceChip(
                    label: Text('${option.pronoun} / ${option.particle}'),
                    selected: pronoun == option,
                    onSelected: (_) {
                      setState(() => pronoun = option);
                      _remember();
                    },
                  ),
              ],
            ),
            if (pronoun == null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  context.tr(
                    'เลือกก่อน ไม่อย่างนั้นอีเมลจะมีทั้ง "ดิฉัน/ผม" และ "ครับ/ค่ะ" ติดไป (จำไว้ให้ครั้งหน้า)',
                    'Pick one, or the email will keep both forms. Remembered for next time.',
                  ),
                  style: TextStyle(color: context.warnColor, fontSize: 13),
                ),
              ),
          ],
          const SizedBox(height: 24),
          Text(
            context.tr('กรอกข้อมูล', 'Fill in the details'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr(
              'ช่องที่ไม่กรอกจะแสดงเป็น [ชื่อช่อง] ในอีเมล ช่องที่มี ★ แอปจำไว้ใช้กับอีเมลแบบอื่นด้วย',
              'Blank fields show as [field name]. Fields marked ★ are remembered for other emails.',
            ),
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 12),
          for (final name in placeholders)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: _controllerFor(name),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: rememberedEmailFields.contains(name) ? '★ $name' : name,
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
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                    style: TextStyle(color: muted, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  SelectableText(filled.subject, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Divider(height: 24),
                  SelectableText(filled.body, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ),
          if (missing)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                context.tr('ยังมีช่อง [ ] ที่ไม่ได้กรอก เช็กก่อนส่งนะ', 'Some [ ] fields are still empty. Check before sending.'),
                style: TextStyle(color: context.warnColor, fontSize: 13),
              ),
            ),
          const SizedBox(height: 20),
          Text(
            context.tr('ส่งอีเมล', 'Send it'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: recipient,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: context.tr('อีเมลผู้รับ (ไม่ใส่ก็ได้)', 'Recipient email (optional)'),
              hintText: 'name@company.com',
              border: const OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _open(mailtoUri(to: recipient.text, subject: filled.subject, body: filled.body)),
            icon: const Icon(Icons.send_outlined),
            label: Text(context.tr('เปิดในแอปอีเมล', 'Open in mail app')),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _open(gmailComposeUri(to: recipient.text, subject: filled.subject, body: filled.body)),
                  icon: const Icon(Icons.open_in_new, size: 18),
                  label: Text(context.tr('เปิดใน Gmail', 'Open in Gmail')),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _copy(filled.body, context.tr('เนื้อหาอีเมล', 'Email body')),
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(context.tr('คัดลอกเนื้อหา', 'Copy body')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            context.tr(
              'แอปอีเมลจะเปิดพร้อมหัวเรื่องและเนื้อหา อ่านทวนแล้วกดส่งเองในแอปนั้น',
              'Your mail app opens with the subject and body filled in. Read it over, then send it there.',
            ),
            style: TextStyle(color: muted, fontSize: 13),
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
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/email-etiquette'),
              icon: const Icon(Icons.menu_book_outlined, size: 18),
              label: Text(context.tr('มารยาทอีเมล: CC, BCC, Reply all, ลายเซ็น', 'Email etiquette: CC, BCC, Reply all, signature')),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
