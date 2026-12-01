import '../../profile/domain/user_profile.dart';

enum ChecklistPhase {
  graduation('🎓', 'หลังเรียนจบ'),
  jobSearch('💼', 'หางาน'),
  beforeStart('✍️', 'ก่อนเริ่มงาน'),
  firstMonth('💰', 'เดือนแรกของการทำงาน'),
  yearly('🧾', 'ทำทุกปี');

  final String emoji;
  final String label;

  const ChecklistPhase(this.emoji, this.label);
}

class ChecklistItem {
  final String id;
  final ChecklistPhase phase;
  final String title;
  final String detail;

  /// หน้าในแอปที่เกี่ยวข้อง (ถ้ามี)
  final String? route;
  final String? routeLabel;

  /// แสดงเฉพาะคนที่มีหนี้ กยศ.
  final bool onlyIfStudentLoan;

  /// แสดงเฉพาะคนที่ยังต้องเข้ารับการตรวจเลือกทหาร
  final bool onlyIfMilitaryService;

  /// แสดงเฉพาะสถานะเหล่านี้ (null = ทุกคน)
  final List<CareerStatus>? forStatuses;

  const ChecklistItem({
    required this.id,
    required this.phase,
    required this.title,
    required this.detail,
    this.route,
    this.routeLabel,
    this.onlyIfStudentLoan = false,
    this.onlyIfMilitaryService = false,
    this.forStatuses,
  });

  /// ยังไม่มีโปรไฟล์ = แสดงทุกข้อ
  bool appliesTo(UserProfile? profile) {
    if (profile == null) return true;

    if (onlyIfStudentLoan && !profile.hasStudentLoan) return false;
    if (onlyIfMilitaryService && !profile.needsMilitaryService) return false;

    final statuses = forStatuses;
    if (statuses != null && !statuses.contains(profile.status)) {
      return false;
    }

    return true;
  }
}

/// ระดับตามความคืบหน้า
String checklistLevel(double progress) {
  if (progress >= 1) return 'พนักงานมือโปร 🏆';
  if (progress >= 0.7) return 'เริ่มเก๋า 😎';
  if (progress >= 0.4) return 'กำลังไปได้สวย 🚀';
  if (progress > 0) return 'เริ่มออกเดินทาง 🌱';
  return 'จบใหม่ป้ายแดง 🎓';
}

List<ChecklistItem> itemsFor(
  List<ChecklistItem> all,
  UserProfile? profile,
) {
  return all.where((item) => item.appliesTo(profile)).toList();
}
