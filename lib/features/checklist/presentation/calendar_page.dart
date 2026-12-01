import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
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
                context.tr('วันสำคัญที่ไม่ควรพลาด 📅', "Dates you shouldn't miss 📅"),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr(
                  'กดเพิ่มทีละเรื่อง ระบบจะเปิด Google Calendar พร้อมกรอกวันหมดเขตให้ '
                  'ตั้งให้วนซ้ำทุกปี แล้วมือถือจะเตือนเองโดยไม่ต้องเปิดแอปนี้',
                  'Add each one and Google Calendar opens with the deadline filled in. '
                  'It repeats every year, so your phone reminds you without opening this app.',
                ),
                style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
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
                          '${reminder.emoji} ${english ? reminder.titleEn : reminder.title}',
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
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.tonalIcon(
                            onPressed: () => _add(context, reminder),
                            icon: const Icon(Icons.event_available),
                            label: Text(context.tr('เพิ่มลงปฏิทิน', 'Add to calendar')),
                          ),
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
              const SizedBox(height: 8),
              InfoBox(context.tr(
                '📱 ใช้ iPhone: ล็อกอิน Google Calendar แล้วเพิ่มบัญชี Google ในแอปปฏิทินของ iPhone นัดหมายจะขึ้นในปฏิทิน iPhone ด้วย',
                '📱 On iPhone: sign in to Google Calendar, then add your Google account to the iPhone Calendar app so the events appear there too.',
              )),
            ],
          );
        },
      ),
    );
  }
}
