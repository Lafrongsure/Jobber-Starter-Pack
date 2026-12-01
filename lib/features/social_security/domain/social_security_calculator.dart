import '../../../core/config/thai_rates.dart';

/// คำนวณเงินสมทบประกันสังคม มาตรา 33
///
/// เพดานค่าจ้างตามกฎกระทรวงฯ พ.ศ. 2568 (ปรับแบบขั้นบันได):
/// - ก่อนปี 2026 (พ.ศ. 2569): ไม่เกิน 15,000 บาท
/// - 2026–2028 (พ.ศ. 2569–2571): ไม่เกิน 17,500 บาท
/// - 2029–2031 (พ.ศ. 2572–2574): ไม่เกิน 20,000 บาท
/// - ตั้งแต่ 2032 (พ.ศ. 2575): ไม่เกิน 23,000 บาท
/// ค่าจ้างขั้นต่ำที่ใช้คำนวณ 1,650 บาท
class SocialSecurityCalculator {
  static const double contributionRate = ThaiRates.socialSecurityRate;

  static const double minimumSalaryBase = ThaiRates.socialSecurityMinWage;

  /// เพดานค่าจ้างของปี ค.ศ. ที่ระบุ (ไม่ระบุ = ปีปัจจุบัน)
  static double maximumSalaryBaseFor([int? year]) {
    final y = year ?? DateTime.now().year;

    for (final ceiling in ThaiRates.socialSecurityWageCeilings) {
      if (y >= ceiling[0]) return ceiling[1];
    }

    return ThaiRates.socialSecurityWageCeilings.last[1];
  }

  /// ฐานเงินเดือนที่ใช้คำนวณประกันสังคม
  static double calculateSalaryBase(
    double monthlySalary, {
    int? year,
  }) {
    if (monthlySalary <= 0) {
      return 0;
    }

    final maximum = maximumSalaryBaseFor(year);

    if (monthlySalary > maximum) {
      return maximum;
    }

    if (monthlySalary < minimumSalaryBase) {
      return minimumSalaryBase;
    }

    return monthlySalary;
  }

  /// เงินสมทบของลูกจ้างต่อเดือน
  static double calculateEmployeeContribution(
    double monthlySalary, {
    int? year,
  }) {
    return calculateSalaryBase(monthlySalary, year: year) *
        contributionRate;
  }

  /// เงินสมทบของนายจ้างต่อเดือน
  static double calculateEmployerContribution(
    double monthlySalary, {
    int? year,
  }) {
    return calculateSalaryBase(monthlySalary, year: year) *
        contributionRate;
  }

  /// ใช้ใน SalaryPage
  static double calculate(
    double monthlySalary, {
    int? year,
  }) {
    return calculateEmployeeContribution(monthlySalary, year: year);
  }

  /// เงินสมทบลูกจ้างต่อปี
  static double calculateAnnual(
    double monthlySalary, {
    int? year,
  }) {
    return calculateEmployeeContribution(monthlySalary, year: year) * 12;
  }
}
