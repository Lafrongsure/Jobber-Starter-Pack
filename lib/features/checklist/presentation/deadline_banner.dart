import 'package:flutter/material.dart';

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
                color: Colors.orange.withValues(alpha: 0.12),
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Text(
                    reminder.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                  title: Text(
                    reminder.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${reminder.detail}\n'
                    '⏰ ${_daysLeftText(reminder.daysLeft(today))}',
                  ),
                  isThreeLine: true,
                  trailing: reminder.route == null
                      ? null
                      : const Icon(Icons.chevron_right),
                  onTap: reminder.route == null
                      ? null
                      : () => Navigator.pushNamed(
                            context,
                            reminder.route!,
                          ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _daysLeftText(int days) {
    if (days <= 0) return 'วันนี้วันสุดท้าย!';
    return 'เหลืออีก $days วัน';
  }
}
