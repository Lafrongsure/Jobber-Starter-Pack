import '../../social_security/domain/social_security_calculator.dart';
import '../../tax/domain/tax_calculator.dart';
import '../../tax/domain/tax_profile.dart';

class JobOffer {
  final String name;
  final double monthlySalary;
  final double bonusMonths;
  final double employerPvdPercent;
  final double allowancePerMonth;
  final double commutePerMonth;

  const JobOffer({
    required this.name,
    required this.monthlySalary,
    this.bonusMonths = 0,
    this.employerPvdPercent = 0,
    this.allowancePerMonth = 0,
    this.commutePerMonth = 0,
  });
}

class OfferResult {
  final JobOffer offer;
  final double annualIncome;
  final double annualTax;
  final double annualSocialSecurity;
  final double employerPvdPerMonth;

  const OfferResult({
    required this.offer,
    required this.annualIncome,
    required this.annualTax,
    required this.annualSocialSecurity,
    required this.employerPvdPerMonth,
  });

  /// เงินสุทธิเฉลี่ยต่อเดือน (รวมโบนัส หักภาษีและประกันสังคม)
  double get netPerMonth =>
      (annualIncome - annualTax - annualSocialSecurity) / 12;

  /// มูลค่าที่ได้จริงต่อเดือน = สุทธิ (รวมเบี้ยเลี้ยงแล้ว) + PVD ส่วนบริษัท − ค่าเดินทาง
  double get realValuePerMonth =>
      netPerMonth + employerPvdPerMonth - offer.commutePerMonth;
}

class OfferComparison {
  static OfferResult evaluate(JobOffer offer, {int? year}) {
    final salary = offer.monthlySalary;
    final annualIncome = salary * (12 + offer.bonusMonths) +
        offer.allowancePerMonth * 12;

    final socialSecurity = SocialSecurityCalculator.calculateAnnual(
      salary,
      year: year,
    );

    final tax = TaxCalculator.calculateTax(
      annualIncome: annualIncome,
      profile: TaxProfile(
        taxYear: year ?? DateTime.now().year,
        socialSecurityDeduction: socialSecurity,
      ),
    );

    return OfferResult(
      offer: offer,
      annualIncome: annualIncome,
      annualTax: tax,
      annualSocialSecurity: socialSecurity,
      employerPvdPerMonth: salary * offer.employerPvdPercent / 100,
    );
  }

  /// เรียงจากมูลค่าจริงต่อเดือนมากไปน้อย
  static List<OfferResult> compare(List<JobOffer> offers, {int? year}) {
    final results = offers
        .where((offer) => offer.monthlySalary > 0)
        .map((offer) => evaluate(offer, year: year))
        .toList();

    results.sort(
      (a, b) => b.realValuePerMonth.compareTo(a.realValuePerMonth),
    );

    return results;
  }
}
