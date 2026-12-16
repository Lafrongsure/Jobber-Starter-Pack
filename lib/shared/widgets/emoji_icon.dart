import 'package:flutter/material.dart';

/// แปลงอีโมจิที่ใช้เป็น "ไอคอนประจำรายการ" ให้เป็นไอคอน Material ที่เปลี่ยนสีตามธีม
/// ข้อมูลยังเก็บเป็นอีโมจิเหมือนเดิม (แก้ข้อมูลง่าย) แค่ตอนแสดงผลใช้ไอคอนแทน
const Map<String, IconData> _emojiIcons = {
  '⏰': Icons.alarm,
  '⚖': Icons.balance,
  '⚙': Icons.settings_outlined,
  '✂': Icons.content_cut,
  '✉': Icons.mail_outline,
  '✍': Icons.edit_outlined,
  '⭐': Icons.star_outline,
  '🇬🇧': Icons.translate,
  '🍜': Icons.ramen_dining_outlined,
  '🎓': Icons.school_outlined,
  '🎤': Icons.mic_none,
  '🎨': Icons.palette_outlined,
  '🎉': Icons.celebration_outlined,
  '🏖': Icons.beach_access_outlined,
  '🏙': Icons.location_city,
  '🏛': Icons.account_balance_outlined,
  '🏠': Icons.home_outlined,
  '🏥': Icons.local_hospital_outlined,
  '🐣': Icons.egg_outlined,
  '👋': Icons.waving_hand_outlined,
  '👥': Icons.group_outlined,
  '💡': Icons.lightbulb_outline,
  '💰': Icons.payments_outlined,
  '💳': Icons.credit_card,
  '💸': Icons.money_off,
  '💻': Icons.laptop,
  '💼': Icons.work_outline,
  '📄': Icons.description_outlined,
  '📅': Icons.event_outlined,
  '📈': Icons.trending_up,
  '📉': Icons.trending_down,
  '📊': Icons.bar_chart,
  '📖': Icons.menu_book_outlined,
  '📝': Icons.edit_note,
  '📞': Icons.phone_outlined,
  '📣': Icons.campaign_outlined,
  '📤': Icons.outbox_outlined,
  '📦': Icons.inventory_2_outlined,
  '📱': Icons.smartphone,
  '🔗': Icons.link,
  '🕗': Icons.schedule,
  '🗓': Icons.calendar_month_outlined,
  '🙋': Icons.front_hand_outlined,
  '🚀': Icons.rocket_launch_outlined,
  '🚇': Icons.train_outlined,
  '🚨': Icons.warning_amber_rounded,
  '🚪': Icons.door_front_door_outlined,
  '🛍': Icons.shopping_bag_outlined,
  '🛑': Icons.block,
  '🛡': Icons.shield_outlined,
  '🤒': Icons.sick_outlined,
  '🤝': Icons.handshake_outlined,
  '🤱': Icons.child_friendly_outlined,
  '🦷': Icons.medical_services_outlined,
  '🧑‍💻': Icons.computer,
  '🧮': Icons.calculate_outlined,
  '🧾': Icons.receipt_long_outlined,
  '🧠': Icons.psychology_outlined,
  '🪖': Icons.military_tech_outlined,
  '✅': Icons.check_circle_outline,
  '⚠': Icons.warning_amber_rounded,
  '🏆': Icons.emoji_events_outlined,
  '🌐': Icons.language,
  '📂': Icons.folder_outlined,
};

/// ไอคอนของอีโมจินี้ (null = ไม่รู้จัก)
IconData? iconForEmoji(String emoji) =>
    _emojiIcons[emoji.replaceAll('️', '').trim()];

/// แสดงไอคอนแทนอีโมจิ
/// [boxed] = วางบนกล่องสีอ่อนของธีม (ใช้หน้ารายการ) / false = ไอคอนเปล่า (ใช้ในชิป)
class EmojiIcon extends StatelessWidget {
  final String emoji;
  final double size;
  final bool boxed;

  const EmojiIcon(
    this.emoji, {
    super.key,
    this.size = 24,
    this.boxed = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final icon = iconForEmoji(emoji);

    if (icon == null) {
      return Text(emoji, style: TextStyle(fontSize: size));
    }
    if (!boxed) {
      return Icon(icon, size: size, color: scheme.primary);
    }
    return Container(
      width: size * 1.75,
      height: size * 1.75,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(size * 0.5),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: size, color: scheme.onPrimaryContainer),
    );
  }
}
