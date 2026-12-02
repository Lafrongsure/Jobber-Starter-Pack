import '../../../core/config/thai_rates.dart';
import '../../social_security/domain/social_security_calculator.dart';
import 'tax_calculator.dart';
import 'tax_profile.dart';

/// ข้อมูลที่ผู้ใช้กรอก (ยอดที่จ่ายจริงทั้งปี)
class DeductionInput {
  final double annualIncome;
  final double socialSecurity;
  final int parents;
  final double lifeInsurance;
  final double healthInsurance;
  final double parentsHealthInsurance;
  final double providentFund;
  final double rmf;
  final double thaiEsg;
  final double homeLoanInterest;

  const DeductionInput({
    required this.annualIncome,
    this.socialSecurity = 0,
    this.parents = 0,
    this.lifeInsurance = 0,
    this.healthInsurance = 0,
    this.parentsHealthInsurance = 0,
    this.providentFund = 0,
    this.rmf = 0,
    this.thaiEsg = 0,
    this.homeLoanInterest = 0,
  });
}

/// 1 รายการลดหย่อน: กรอกเท่าไร ใช้สิทธิได้จริงเท่าไร
class DeductionLine {
  final String label;
  final double claimed;
  final double allowed;
  final String rule;

  /// ชื่อและเงื่อนไขภาษาอังกฤษ
  final String labelEn;
  final String ruleEn;

  const DeductionLine({
    required this.label,
    required this.claimed,
    required this.allowed,
    required this.rule,
    this.labelEn = '',
    this.ruleEn = '',
  });

  bool get isCapped => claimed > allowed + 0.01;
}

class DeductionResult {
  final List<DeductionLine> lines;
  final double taxableBefore;
  final double taxableAfter;
  final double taxBefore;
  final double taxAfter;
  final double marginalRate;
  final double rmfRoom;
  final double thaiEsgRoom;

  const DeductionResult({
    required this.lines,
    required this.taxableBefore,
    required this.taxableAfter,
    required this.taxBefore,
    required this.taxAfter,
    required this.marginalRate,
    required this.rmfRoom,
    required this.thaiEsgRoom,
  });

  double get saved => taxBefore - taxAfter;

  double get totalDeductions =>
      lines.fold<double>(0, (sum, line) => sum + line.allowed);
}

/// วางแผนลดหย่อนภาษีเงินได้บุคคลธรรมดา (เงินเดือน)
/// เพดานอ้างอิงสิทธิลดหย่อนปีภาษี 2569 — ตรวจสอบกับกรมสรรพากรทุกปี
class TaxDeductionPlanner {
  static const double personalAllowance = ThaiRates.personalAllowance;
  static const double parentAllowance = ThaiRates.parentAllowance;
  static const int maxParents = 2;
  static const double lifeInsuranceCap = ThaiRates.lifeInsuranceCap;
  static const double healthInsuranceCap = ThaiRates.healthInsuranceCap;
  static const double parentsHealthInsuranceCap = ThaiRates.parentsHealthInsuranceCap;
  static const double providentFundRate = ThaiRates.providentFundRate;
  static const double rmfRate = ThaiRates.rmfRate;
  static const double retirementGroupCap = ThaiRates.retirementGroupCap;
  static const double thaiEsgRate = ThaiRates.thaiEsgRate;
  static const double thaiEsgCap = ThaiRates.thaiEsgCap;
  static const double homeLoanInterestCap = ThaiRates.homeLoanInterestCap;

  /// ประกันสังคมที่หักได้สูงสุดต่อปี ตามเพดานค่าจ้างของปีนั้น
  static double socialSecurityCap([int? year]) {
    return SocialSecurityCalculator.maximumSalaryBaseFor(year) *
        SocialSecurityCalculator.contributionRate *
        12;
  }

  static double _min(double a, double b) => a < b ? a : b;

  static double _clamp(double value, double cap) {
    if (value <= 0) return 0;
    return _min(value, cap);
  }

  static DeductionResult plan(DeductionInput input, {int? year}) {
    final income = input.annualIncome;

    final socialSecurity = _clamp(
      input.socialSecurity,
      socialSecurityCap(year),
    );

    final int parents = input.parents < 0
        ? 0
        : (input.parents > maxParents ? maxParents : input.parents);

    final life = _clamp(input.lifeInsurance, lifeInsuranceCap);
    final health = _clamp(
      input.healthInsurance,
      _min(healthInsuranceCap, lifeInsuranceCap - life),
    );

    final parentsHealth = _clamp(
      input.parentsHealthInsurance,
      parentsHealthInsuranceCap,
    );

    final providentFund = _clamp(
      input.providentFund,
      _min(income * providentFundRate, retirementGroupCap),
    );
    final rmf = _clamp(
      input.rmf,
      _min(income * rmfRate, retirementGroupCap - providentFund),
    );

    final thaiEsgLimit = _min(income * thaiEsgRate, thaiEsgCap);
    final thaiEsg = _clamp(input.thaiEsg, thaiEsgLimit);

    final homeLoan = _clamp(
      input.homeLoanInterest,
      homeLoanInterestCap,
    );

    final lines = <DeductionLine>[
      const DeductionLine(
        label: 'ลดหย่อนส่วนตัว',
        claimed: personalAllowance,
        allowed: personalAllowance,
        rule: 'ได้ทุกคน 60,000 บาท',
        labelEn: 'Personal allowance',
        ruleEn: '60,000 baht for everyone',
      ),
      DeductionLine(
        label: 'ประกันสังคม',
        claimed: input.socialSecurity,
        allowed: socialSecurity,
        rule: 'ตามที่จ่ายจริง',
        labelEn: 'Social security',
        ruleEn: 'Amount actually paid',
      ),
      DeductionLine(
        label: 'เลี้ยงดูพ่อแม่',
        claimed: input.parents * parentAllowance,
        allowed: parents * parentAllowance,
        rule: 'คนละ 30,000 บาท (อายุ 60+ รายได้ไม่เกิน 30,000/ปี)',
        labelEn: 'Parent care',
        ruleEn: '30,000 baht each (aged 60+, income up to 30,000/year)',
      ),
      DeductionLine(
        label: 'ประกันชีวิต',
        claimed: input.lifeInsurance,
        allowed: life,
        rule: 'ไม่เกิน 100,000 บาท',
        labelEn: 'Life insurance',
        ruleEn: 'Up to 100,000 baht',
      ),
      DeductionLine(
        label: 'ประกันสุขภาพตัวเอง',
        claimed: input.healthInsurance,
        allowed: health,
        rule: 'ไม่เกิน 25,000 บาท และรวมกับประกันชีวิตไม่เกิน 100,000',
        labelEn: 'Own health insurance',
        ruleEn: 'Up to 25,000 baht, and up to 100,000 combined with life insurance',
      ),
      DeductionLine(
        label: 'ประกันสุขภาพพ่อแม่',
        claimed: input.parentsHealthInsurance,
        allowed: parentsHealth,
        rule: 'ไม่เกิน 15,000 บาท',
        labelEn: 'Parents\' health insurance',
        ruleEn: 'Up to 15,000 baht',
      ),
      DeductionLine(
        label: 'กองทุนสำรองเลี้ยงชีพ (PVD)',
        claimed: input.providentFund,
        allowed: providentFund,
        rule: 'ไม่เกิน 15% ของค่าจ้าง',
        labelEn: 'Provident fund (PVD)',
        ruleEn: 'Up to 15% of wages',
      ),
      DeductionLine(
        label: 'RMF',
        claimed: input.rmf,
        allowed: rmf,
        rule: 'ไม่เกิน 30% ของเงินได้ และรวม PVD ไม่เกิน 500,000',
        labelEn: 'RMF',
        ruleEn: 'Up to 30% of income, and up to 500,000 combined with PVD',
      ),
      DeductionLine(
        label: 'Thai ESG',
        claimed: input.thaiEsg,
        allowed: thaiEsg,
        rule: 'ไม่เกิน 30% ของเงินได้ และไม่เกิน 300,000',
        labelEn: 'Thai ESG',
        ruleEn: 'Up to 30% of income, and up to 300,000',
      ),
      DeductionLine(
        label: 'ดอกเบี้ยบ้าน',
        claimed: input.homeLoanInterest,
        allowed: homeLoan,
        rule: 'ไม่เกิน 100,000 บาท',
        labelEn: 'Home loan interest',
        ruleEn: 'Up to 100,000 baht',
      ),
    ].where((line) => line.claimed > 0).toList();

    // ก่อนวางแผน: ลดหย่อนส่วนตัว + ประกันสังคม
    final before = TaxProfile(
      taxYear: year ?? DateTime.now().year,
      socialSecurityDeduction: socialSecurity,
    );

    // หลังวางแผน: ทุกรายการ (ส่วนตัวรวมอยู่ใน TaxProfile แล้ว)
    final extra = parents * parentAllowance +
        life +
        health +
        parentsHealth +
        providentFund +
        rmf +
        thaiEsg +
        homeLoan;

    final after = TaxProfile(
      taxYear: year ?? DateTime.now().year,
      socialSecurityDeduction: socialSecurity,
      otherDeductions: extra,
    );

    final taxableAfter = TaxCalculator.calculateTaxableIncome(
      annualIncome: income,
      profile: after,
    );

    final rmfRoom = _min(
          income * rmfRate,
          retirementGroupCap - providentFund,
        ) -
        rmf;

    return DeductionResult(
      lines: lines,
      taxableBefore: TaxCalculator.calculateTaxableIncome(
        annualIncome: income,
        profile: before,
      ),
      taxableAfter: taxableAfter,
      taxBefore: TaxCalculator.calculateTax(
        annualIncome: income,
        profile: before,
      ),
      taxAfter: TaxCalculator.calculateTax(
        annualIncome: income,
        profile: after,
      ),
      marginalRate: TaxCalculator.marginalRate(taxableAfter),
      rmfRoom: rmfRoom > 0 ? rmfRoom : 0,
      thaiEsgRoom: thaiEsgLimit - thaiEsg,
    );
  }
}
