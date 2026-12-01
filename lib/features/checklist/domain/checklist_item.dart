import '../../profile/domain/user_profile.dart';

enum ChecklistPhase {
  graduation('🎓', 'หลังเรียนจบ', 'After graduation'),
  jobSearch('💼', 'หางาน', 'Job hunting'),
  beforeStart('✍️', 'ก่อนเริ่มงาน', 'Before your first day'),
  firstMonth('💰', 'เดือนแรกของการทำงาน', 'First month at work'),
  yearly('🧾', 'ทำทุกปี', 'Every year');

  final String emoji;
  final String label;
  final String labelEn;

  const ChecklistPhase(this.emoji, this.label, this.labelEn);
}

class ChecklistItem {
  final String id;
  final ChecklistPhase phase;
  final String title;
  final String detail;

  /// ภาษาอังกฤษ
  final String titleEn;
  final String detailEn;

  /// หน้าในแอปที่เกี่ยวข้อง (ถ้ามี)
  final String? route;
  final String? routeLabel;
  final String? routeLabelEn;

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
    required this.titleEn,
    required this.detailEn,
    this.route,
    this.routeLabel,
    this.routeLabelEn,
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
String checklistLevel(double progress, {bool english = false}) {
  if (progress >= 1) return english ? 'Pro employee 🏆' : 'พนักงานมือโปร 🏆';
  if (progress >= 0.7) return english ? 'Getting seasoned 😎' : 'เริ่มเก๋า 😎';
  if (progress >= 0.4) return english ? 'On a roll 🚀' : 'กำลังไปได้สวย 🚀';
  if (progress > 0) return english ? 'Journey started 🌱' : 'เริ่มออกเดินทาง 🌱';
  return english ? 'Fresh graduate 🎓' : 'จบใหม่ป้ายแดง 🎓';
}

List<ChecklistItem> itemsFor(
  List<ChecklistItem> all,
  UserProfile? profile,
) {
  return all.where((item) => item.appliesTo(profile)).toList();
}
