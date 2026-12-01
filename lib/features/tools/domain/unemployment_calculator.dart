import '../../../core/config/thai_rates.dart';
import '../../social_security/domain/social_security_calculator.dart';

enum LeaveReason {
  laidOff('ถูกเลิกจ้าง'),
  resigned('ลาออกเอง / หมดสัญญา');

  final String label;

  const LeaveReason(this.label);
}

class UnemploymentResult {
  final bool eligible;
  final double wageBase;
  final double rate;
  final int maxDays;

  const UnemploymentResult({
    required this.eligible,
    required this.wageBase,
    required this.rate,
    required this.maxDays,
  });

  double get perMonth => eligible ? wageBase * rate : 0;

  double get maxMonths => maxDays / 30;

  double get total => perMonth * maxMonths;
}

/// เงินทดแทนกรณีว่างงานของผู้ประกันตนมาตรา 33
class UnemploymentCalculator {
  static UnemploymentResult calculate({
    required double monthlySalary,
    required LeaveReason reason,
    required int contributionMonths,
    int? year,
  }) {
    final laidOff = reason == LeaveReason.laidOff;

    return UnemploymentResult(
      eligible: monthlySalary > 0 &&
          contributionMonths >= ThaiRates.unemploymentMinContributionMonths,
      // ฐานเดียวกับที่ใช้คิดเงินสมทบ (มีเพดานตามปี)
      wageBase: SocialSecurityCalculator.calculateSalaryBase(
        monthlySalary,
        year: year,
      ),
      rate: laidOff
          ? ThaiRates.unemploymentLaidOffRate
          : ThaiRates.unemploymentResignRate,
      maxDays: laidOff
          ? ThaiRates.unemploymentLaidOffDays
          : ThaiRates.unemploymentResignDays,
    );
  }
}
