/// ตัวเลขภาษีและประกันสังคมที่ต้องตรวจสอบ/อัปเดตทุกปี
/// ─────────────────────────────────────────────────────────
/// ปีภาษีอ้างอิง: 2569 (ค.ศ. 2026)
/// แหล่งที่ควรเช็ก: กรมสรรพากร (rd.go.th), สำนักงานประกันสังคม (sso.go.th)
/// แก้ไฟล์นี้ไฟล์เดียว ทุกหน้าในแอปจะใช้ค่าใหม่ทันที
class ThaiRates {
  ThaiRates._();

  /// ปีภาษี (พ.ศ.) ที่ข้อมูลในไฟล์นี้อ้างอิง
  static const int taxYearBE = 2569;

  /// วันที่ตรวจสอบตัวเลขในไฟล์นี้กับแหล่งข้อมูลล่าสุด (แก้ทุกครั้งที่อัปเดต)
  static const String lastReviewed = 'ธ.ค. 2569';
  static const String lastReviewedEn = 'Dec 2026';

  // ───────────── ภาษีเงินได้บุคคลธรรมดา ─────────────

  /// ขั้นบันไดภาษี: [เพดานบนของขั้น, อัตรา]
  static const List<List<double>> taxBrackets = [
    [150000, 0.00],
    [300000, 0.05],
    [500000, 0.10],
    [750000, 0.15],
    [1000000, 0.20],
    [2000000, 0.25],
    [5000000, 0.30],
    [double.infinity, 0.35],
  ];

  /// ค่าใช้จ่ายเงินเดือน/ค่าจ้าง 40(1)+40(2)
  static const double employmentExpenseRate = 0.50;
  static const double employmentExpenseCap = 100000;

  // ───────────── ค่าลดหย่อน ─────────────

  static const double personalAllowance = 60000;
  static const double parentAllowance = 30000;
  static const double lifeInsuranceCap = 100000;
  static const double healthInsuranceCap = 25000;
  static const double parentsHealthInsuranceCap = 15000;
  static const double providentFundRate = 0.15;
  static const double rmfRate = 0.30;

  /// PVD + RMF + ประกันบำนาญ ฯลฯ รวมกันไม่เกิน
  static const double retirementGroupCap = 500000;
  static const double thaiEsgRate = 0.30;
  static const double thaiEsgCap = 300000;
  static const double homeLoanInterestCap = 100000;

  // ───────────── ค่าแรงขั้นต่ำ (ใช้เตือนตอนกรอกเงินเดือน) ─────────────

  /// ค่าจ้างขั้นต่ำต่อวัน ต่ำสุด/สูงสุดตามจังหวัด (ประกาศคณะกรรมการค่าจ้าง ใช้ตั้งแต่ปี 2568)
  static const double minimumDailyWageLow = 337;
  static const double minimumDailyWageHigh = 400;

  // ───────────── ประกันสังคม มาตรา 33 ─────────────

  static const double socialSecurityRate = 0.05;
  static const double socialSecurityMinWage = 1650;

  /// เพดานค่าจ้างตามช่วงปี (ค.ศ.): [ปีที่เริ่มใช้, เพดาน] เรียงจากใหม่ไปเก่า
  static const List<List<double>> socialSecurityWageCeilings = [
    [2032, 23000],
    [2029, 20000],
    [2026, 17500],
    [0, 15000],
  ];

  // ───────────── เงินทดแทนกรณีว่างงาน (ม.33) ─────────────

  /// ถูกเลิกจ้าง: % ของค่าจ้าง และจำนวนวันสูงสุดต่อปี
  static const double unemploymentLaidOffRate = 0.50;
  static const int unemploymentLaidOffDays = 180;

  /// ลาออก / สิ้นสุดสัญญา
  static const double unemploymentResignRate = 0.30;
  static const int unemploymentResignDays = 90;

  /// ต้องส่งเงินสมทบอย่างน้อยกี่เดือน ภายในกี่เดือนก่อนว่างงาน
  static const int unemploymentMinContributionMonths = 6;
  static const int unemploymentLookbackMonths = 15;

  /// ต้องขึ้นทะเบียนว่างงานภายในกี่วัน
  static const int unemploymentRegisterWithinDays = 30;
}
