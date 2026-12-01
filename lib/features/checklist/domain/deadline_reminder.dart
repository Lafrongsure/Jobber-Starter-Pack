import '../../profile/domain/user_profile.dart';

/// เดดไลน์ที่วนกลับมาทุกปี แสดงเตือนในช่วง [startMonth/startDay] ถึง [endMonth/endDay]
class DeadlineReminder {
  final String id;
  final String emoji;
  final String title;
  final String detail;
  final String titleEn;
  final String detailEn;
  final int startMonth;
  final int startDay;
  final int endMonth;
  final int endDay;
  final String? route;

  final bool onlyIfStudentLoan;
  final bool onlyIfMilitaryService;

  /// ต้องมีรายได้ (ทำงานประจำหรือฟรีแลนซ์)
  final bool onlyIfHasIncome;

  const DeadlineReminder({
    required this.id,
    required this.emoji,
    required this.title,
    required this.detail,
    required this.titleEn,
    required this.detailEn,
    required this.startMonth,
    required this.startDay,
    required this.endMonth,
    required this.endDay,
    this.route,
    this.onlyIfStudentLoan = false,
    this.onlyIfMilitaryService = false,
    this.onlyIfHasIncome = false,
  });

  bool isActiveOn(DateTime date) {
    final today = DateTime(date.year, date.month, date.day);
    final start = DateTime(date.year, startMonth, startDay);
    final end = DateTime(date.year, endMonth, endDay);

    return !today.isBefore(start) && !today.isAfter(end);
  }

  /// เหลืออีกกี่วันถึงวันสุดท้าย
  int daysLeft(DateTime date) {
    final today = DateTime(date.year, date.month, date.day);
    final end = DateTime(date.year, endMonth, endDay);

    return end.difference(today).inDays;
  }

  bool appliesTo(UserProfile? profile) {
    if (profile == null) {
      // ยังไม่มีโปรไฟล์: แสดงเฉพาะเรื่องที่ใช้กับทุกคน
      return !onlyIfStudentLoan && !onlyIfMilitaryService;
    }

    if (onlyIfStudentLoan && !profile.hasStudentLoan) return false;
    if (onlyIfMilitaryService && !profile.needsMilitaryService) return false;
    if (onlyIfHasIncome && !profile.hasJob) return false;

    return true;
  }
}

const List<DeadlineReminder> deadlineReminders = [
  DeadlineReminder(
    id: 'year_end_deduction',
    emoji: '🧮',
    title: 'วางแผนลดหย่อนภาษีก่อนสิ้นปี',
    detail: 'ประกันและกองทุนลดหย่อนต้องซื้อภายใน 31 ธ.ค.',
    titleEn: 'Plan tax deductions before year end',
    detailEn: 'Insurance and tax-saving funds must be bought by 31 Dec.',
    startMonth: 11,
    startDay: 1,
    endMonth: 12,
    endDay: 31,
    route: '/tax-deduction',
    onlyIfHasIncome: true,
  ),
  DeadlineReminder(
    id: 'request_50_tawi',
    emoji: '📄',
    title: 'ขอหนังสือ 50 ทวิ',
    detail: 'ใช้ยื่นภาษี ขอจากบริษัทหรือผู้ว่าจ้าง',
    titleEn: 'Get your 50 ทวิ certificate',
    detailEn: 'Needed to file tax. Ask your company or clients.',
    startMonth: 1,
    startDay: 1,
    endMonth: 2,
    endDay: 28,
    onlyIfHasIncome: true,
  ),
  DeadlineReminder(
    id: 'file_tax',
    emoji: '🧾',
    title: 'ยื่นภาษีเงินได้ประจำปี',
    detail: 'แบบกระดาษภายใน 31 มี.ค. ยื่นออนไลน์มักได้ขยายถึงต้น เม.ย.',
    titleEn: 'File your income tax return',
    detailEn: 'Paper by 31 Mar; online filing is usually extended to early April.',
    startMonth: 1,
    startDay: 1,
    endMonth: 4,
    endDay: 8,
    route: '/tax-filing',
    onlyIfHasIncome: true,
  ),
  DeadlineReminder(
    id: 'military_selection',
    emoji: '🪖',
    title: 'การตรวจเลือกทหารประจำปี',
    detail: 'จัดช่วง 1–12 เม.ย. เช็กวันและสถานที่กับสัสดีอำเภอ',
    titleEn: 'Annual military selection',
    detailEn: 'Held 1–12 April. Check the date and place with your district military office.',
    startMonth: 3,
    startDay: 1,
    endMonth: 4,
    endDay: 12,
    onlyIfMilitaryService: true,
  ),
  DeadlineReminder(
    id: 'student_loan_payment',
    emoji: '🎓',
    title: 'ชำระหนี้ กยศ. รายปี',
    detail: 'ถ้าผ่อนแบบรายปี ครบกำหนด 5 ก.ค. เช็กยอดในแอป กยศ. Connect',
    titleEn: 'Pay your student loan (กยศ.)',
    detailEn: 'Yearly installments are due 5 July. Check your balance in กยศ. Connect.',
    startMonth: 6,
    startDay: 1,
    endMonth: 7,
    endDay: 5,
    onlyIfStudentLoan: true,
  ),
];

List<DeadlineReminder> activeReminders(
  DateTime date,
  UserProfile? profile,
) {
  final active = deadlineReminders
      .where((r) => r.isActiveOn(date) && r.appliesTo(profile))
      .toList();

  active.sort((a, b) => a.daysLeft(date).compareTo(b.daysLeft(date)));

  return active;
}
