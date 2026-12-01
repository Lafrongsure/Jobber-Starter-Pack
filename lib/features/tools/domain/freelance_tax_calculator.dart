import '../../tax/domain/tax_calculator.dart';
import '../../tax/domain/tax_profile.dart';

class FreelanceTaxResult {
  final double totalIncome;
  final double expenses;
  final double taxableIncome;
  final double tax;
  final double withheld;

  const FreelanceTaxResult({
    required this.totalIncome,
    required this.expenses,
    required this.taxableIncome,
    required this.tax,
    required this.withheld,
  });

  /// บวก = ต้องจ่ายเพิ่ม, ลบ = ได้เงินคืน
  double get balance => tax - withheld;

  bool get isRefund => balance < 0;
}

/// ภาษีของฟรีแลนซ์ที่มีเงินได้ประเภท 40(2) (ค่าจ้างทำงาน/ค่าบริการ)
/// ผู้ว่าจ้างมักหัก ณ ที่จ่าย 3% ไว้ก่อน แล้วไปคิดภาษีจริงตอนยื่น ภ.ง.ด.90
/// เงินได้ 40(1) + 40(2) หักค่าใช้จ่ายรวมกัน 50% ไม่เกิน 100,000
class FreelanceTaxCalculator {
  static const double withholdingRate = 0.03;

  static FreelanceTaxResult calculate({
    required double freelanceIncome,
    double salaryIncome = 0,
    double socialSecurity = 0,
    double otherDeductions = 0,
    double? withheld,
  }) {
    final total = freelanceIncome + salaryIncome;

    final profile = TaxProfile(
      taxYear: DateTime.now().year,
      socialSecurityDeduction: socialSecurity,
      otherDeductions: otherDeductions,
    );

    return FreelanceTaxResult(
      totalIncome: total,
      expenses: total <= 0 ? 0 : TaxCalculator.calculateExpenses(total),
      taxableIncome: TaxCalculator.calculateTaxableIncome(
        annualIncome: total,
        profile: profile,
      ),
      tax: TaxCalculator.calculateTax(
        annualIncome: total,
        profile: profile,
      ),
      withheld: withheld ?? freelanceIncome * withholdingRate,
    );
  }
}
