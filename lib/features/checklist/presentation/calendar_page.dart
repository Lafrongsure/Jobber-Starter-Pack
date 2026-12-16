import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/download.dart';
import '../../../shared/widgets/number_field.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/calendar_link.dart';
import '../domain/deadline_reminder.dart';

/// เพิ่มวันสำคัญประจำปีลงปฏิทินในมือถือ
class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  Future<void> _add(BuildContext context, DeadlineReminder reminder) async {
    final uri = googleCalendarUri(
      reminder,
      DateTime.now(),
      english: context.isEnglish,
    );
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('เปิดปฏิทินไม่ได้', 'Could not open the calendar')),
        ),
      );
    }
  }

  /// ไฟล์ปฏิทินมาตรฐาน สำหรับ Apple Calendar, Outlook, Samsung และแอปอื่น
  Future<void> _download(BuildContext context, List<DeadlineReminder> reminders, String fileName) async {
    final ics = icsFor(reminders, DateTime.now(), english: context.isEnglish);
    final ok = await downloadTextFile(fileName, ics, 'text/calendar');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok
            ? context.tr('ดาวน์โหลดไฟล์ปฏิทินแล้ว เปิดไฟล์เพื่อเพิ่มลงปฏิทิน', 'Calendar file downloaded. Open it to add the events.')
            : context.tr('ดาวน์โหลดไม่ได้ในแอปนี้ ลองใช้ปุ่ม Google Calendar แทน', 'Could not download here. Try the Google Calendar button instead.')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เพิ่มลงปฏิทิน', 'Add to calendar')),
        centerTitle: true,
      ),
      body: ValueListenableBuilder<UserProfile?>(
        valueListenable: AppStorage.profile,
        builder: (context, profile, _) {
          final now = DateTime.now();
          final english = context.isEnglish;
          final reminders = deadlineReminders
              .where((reminder) => reminder.appliesTo(profile))
              .toList()
            ..sort((a, b) =>
                nextDeadline(a, now).compareTo(nextDeadline(b, now)));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                context.tr('วันสำคัญที่ไม่ควรพลาด', "Dates you shouldn't miss 📅"),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr(
                  'เพิ่มลงปฏิทินในเครื่องครั้งเดียว ตั้งให้วนซ้ำทุกปีและเตือนก่อนหมดเขต 7 วันกับ 1 วัน '
                  'มือถือจะเตือนเองโดยไม่ต้องเปิดแอปนี้ ใช้ได้ทั้ง Google Calendar, ปฏิทินของ Apple, Outlook และแอปอื่น',
                  'Add them once. They repeat every year with reminders 7 days and 1 day before. '
                  'Works with Google Calendar, Apple Calendar, Outlook and other apps.',
                ),
                style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              if (reminders.isNotEmpty)
                FilledButton.icon(
                  onPressed: () => _download(context, reminders, 'jobber-deadlines.ics'),
                  icon: const Icon(Icons.download),
                  label: Text(context.tr(
                    'เพิ่มทุกเรื่องในครั้งเดียว (ไฟล์ .ics)',
                    'Add all at once (.ics file)',
                  )),
                ),
              const SizedBox(height: 8),
              const _HowToCard(),
              const SizedBox(height: 16),
              for (final reminder in reminders)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          english ? reminder.titleEn : reminder.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.tr('หมดเขต ', 'Deadline: ') +
                              formatShortDate(nextDeadline(reminder, now), english: english),
                          style: TextStyle(color: Theme.of(context).colorScheme.primary),
                        ),
                        const SizedBox(height: 4),
                        Text(english ? reminder.detailEn : reminder.detail),
                        const SizedBox(height: 8),
                        Wrap(
                          alignment: WrapAlignment.end,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => _download(context, [reminder], 'jobber-${reminder.id}.ics'),
                              icon: const Icon(Icons.download, size: 18),
                              label: Text(context.tr('ปฏิทินอื่น (.ics)', 'Other calendar (.ics)')),
                            ),
                            FilledButton.tonalIcon(
                              onPressed: () => _add(context, reminder),
                              icon: const Icon(Icons.event_available),
                              label: const Text('Google Calendar'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              if (profile == null)
                InfoBox(context.tr(
                  '💡 กรอกโปรไฟล์ก่อน จะเห็นวันสำคัญที่ตรงกับตัวเองครบขึ้น เช่น ผ่อน กยศ. และตรวจเลือกทหาร',
                  '💡 Fill in your profile to see every date that applies to you, such as student loan payments and military selection.',
                )),

            ],
          );
        },
      ),
    );
  }
}

/// วิธีเพิ่มลงปฏิทิน แยกตามเครื่อง
class _HowToCard extends StatelessWidget {
  const _HowToCard();

  @override
  Widget build(BuildContext context) {
    final rows = [
      (Icons.android, 'Android', context.tr(
        'กด Google Calendar ได้เลย ถ้ามือถือล็อกอินบัญชี Google เดียวกัน นัดจะขึ้นในแอปปฏิทินและเตือนเอง (Samsung Calendar ดึงจาก Google ได้)',
        'Use Google Calendar. If your phone uses the same Google account, events appear and remind you. Samsung Calendar can sync with Google too.',
      )),
      (Icons.phone_iphone, 'iPhone / iPad', context.tr(
        'กด "ปฏิทินอื่น (.ics)" แล้วเลือกเพิ่มลงปฏิทิน ถ้าไม่ขึ้น ใช้ Google Calendar แล้วเพิ่มบัญชี Google ใน การตั้งค่า > ปฏิทิน > บัญชี',
        'Tap "Other calendar (.ics)" and add the events. If that does not work, use Google Calendar and add your Google account in Settings > Calendar > Accounts.',
      )),
      (Icons.laptop_mac, 'Mac', context.tr(
        'ดาวน์โหลดไฟล์ .ics แล้วดับเบิลคลิก แอปปฏิทินจะเปิดให้เลือกว่าจะเพิ่มลงปฏิทินไหน',
        'Download the .ics file and double-click it. Calendar opens and asks which calendar to add it to.',
      )),
      (Icons.desktop_windows_outlined, 'Windows', context.tr(
        'ดาวน์โหลดไฟล์ .ics แล้วเปิดด้วย Outlook หรือแอปปฏิทิน ถ้าใช้ outlook.com ไปที่ปฏิทิน > เพิ่มปฏิทิน > อัปโหลดจากไฟล์',
        'Download the .ics file and open it with Outlook or the Calendar app. On outlook.com: Calendar > Add calendar > Upload from file.',
      )),
      (Icons.devices_other, context.tr('แอปอื่น', 'Other apps'), context.tr(
        'แอปปฏิทินส่วนใหญ่นำเข้าไฟล์ .ics ได้ มองหาเมนู "นำเข้า" หรือ Import',
        'Most calendar apps can import an .ics file. Look for "Import".',
      )),
    ];
    final scheme = Theme.of(context).colorScheme;

    return Card(
      color: scheme.secondaryContainer,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Icon(Icons.help_outline, color: scheme.primary),
          title: Text(context.tr('วิธีเพิ่มในเครื่องของคุณ', 'How to add on your device')),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          children: [
            for (final (icon, device, how) in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 20, color: scheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(text: '$device\n', style: const TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: how),
                        ]),
                        style: const TextStyle(height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
