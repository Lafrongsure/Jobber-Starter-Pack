import 'tax_profile.dart';

class TaxCalculator {
  /// อัตราภาษีเงินได้บุคคลธรรมดาแบบขั้นบันได
  /// (เพดานบนของขั้น, อัตราภาษี)
  static const List<List<double>> _brackets = [
    [150000, 0.00],
    [300000, 0.05],
    [500000, 0.10],
    [750000, 0.15],
    [1000000, 0.20],
    [2000000, 0.25],
    [5000000, 0.30],
    [double.infinity, 0.35],
  ];

  /// ค่าใช้จ่ายเงินเดือน 50% ไม่เกินเพดานใน profile (ปกติ 100,000)
  static double calculateExpenses(
    double annualIncome, {
    TaxProfile? profile,
  }) {
    final rate = profile?.expenseRate ?? 0.5;
    final maximum = profile?.maximumEmploymentExpense ?? 100000.0;

    final expenses = annualIncome * rate;

    return expenses > maximum ? maximum : expenses;
  }

  /// เงินได้สุทธิ = รายได้ − ค่าใช้จ่าย − ค่าลดหย่อนทั้งหมด
  /// (รวมลดหย่อนส่วนตัว 60,000 และประกันสังคม)
  static double calculateTaxableIncome({
    required double annualIncome,
    required TaxProfile profile,
  }) {
    if (annualIncome <= 0) {
      return 0;
    }

    final taxable = annualIncome -
        calculateExpenses(annualIncome, profile: profile) -
        profile.totalDeductions -
        profile.otherDeductions;

    return taxable > 0 ? taxable : 0;
  }

  static double calculateTax({
    required double annualIncome,
    required TaxProfile profile,
  }) {
    final taxableIncome = calculateTaxableIncome(
      annualIncome: annualIncome,
      profile: profile,
    );

    double tax = 0;
    double lower = 0;

    for (final bracket in _brackets) {
      final upper = bracket[0];
      final rate = bracket[1];

      if (taxableIncome <= lower) {
        break;
      }

      final top = taxableIncome < upper ? taxableIncome : upper;
      tax += (top - lower) * rate;
      lower = upper;
    }

    return tax;
  }

  /// อัตราภาษีขั้นสุดท้ายของเงินได้สุทธินี้ (marginal rate)
  /// เช่น 0.05 = ทุก 1,000 บาทที่ลดหย่อนเพิ่ม ประหยัดภาษีได้ 50 บาท
  static double marginalRate(double taxableIncome) {
    for (final bracket in _brackets) {
      if (taxableIncome <= bracket[0]) {
        return bracket[1];
      }
    }

    return _brackets.last[1];
  }
}
