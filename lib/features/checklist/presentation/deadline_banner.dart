import 'package:flutter/material.dart';

import '../../../core/i18n/app_language.dart';

import '../../../core/storage/app_storage.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/deadline_reminder.dart';

/// แสดงเดดไลน์ที่กำลังจะถึงตามวันที่ปัจจุบัน
/// ไม่มีเดดไลน์ช่วงนี้ = ไม่แสดงอะไร
class DeadlineBanner extends StatelessWidget {
  /// กำหนดวันที่เองได้ (ใช้ตอนทดสอบ)
  final DateTime? date;

  const DeadlineBanner({
    super.key,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserProfile?>(
      valueListenable: AppStorage.profile,
      builder: (context, profile, _) {
        final today = date ?? DateTime.now();
        final reminders = activeReminders(today, profile);

        if (reminders.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          children: [
            for (final reminder in reminders)
              Card(
                color: Color.alphaBlend(Colors.orange.withValues(alpha: 0.12), Theme.of(context).colorScheme.surface),
                margin: const EdgeInsets.only(bottom: 8),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: reminder.route == null
                      ? null
                      : () => Navigator.pushNamed(
                            context,
                            reminder.route!,
                          ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reminder.emoji,
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr(reminder.title, reminder.titleEn),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(context.tr(reminder.detail, reminder.detailEn)),
                              const SizedBox(height: 2),
                              Text(
                                '⏰ ${_daysLeftText(context, reminder.daysLeft(today))}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (reminder.route != null)
                          const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _daysLeftText(BuildContext context, int days) {
    if (days <= 0) return context.tr('วันนี้วันสุดท้าย!', 'Today is the last day!');
    return context.tr('เหลืออีก $days วัน', '$days days left');
  }
}
