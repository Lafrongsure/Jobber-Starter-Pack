class TaxProfile {
  static const double defaultPersonalAllowance = 60000;

  final int taxYear;

  final double personalAllowance;
  final double spouseAllowance;
  final double childAllowance;
  final double lifeInsuranceAllowance;
  final double healthInsuranceAllowance;
  final double homeLoanInterestAllowance;
  final double socialSecurityDeduction;
  final double otherDeductions;

  final double expenseRate;
  final double maximumEmploymentExpense;

  const TaxProfile({
    required this.taxYear,
    this.personalAllowance = defaultPersonalAllowance,
    this.spouseAllowance = 0,
    this.childAllowance = 0,
    this.lifeInsuranceAllowance = 0,
    this.healthInsuranceAllowance = 0,
    this.homeLoanInterestAllowance = 0,
    this.socialSecurityDeduction = 0,
    this.otherDeductions = 0,
    this.expenseRate = 0.50,
    this.maximumEmploymentExpense = 100000,
  });

  double get totalDeductions {
    return personalAllowance +
        spouseAllowance +
        childAllowance +
        lifeInsuranceAllowance +
        healthInsuranceAllowance +
        homeLoanInterestAllowance +
        socialSecurityDeduction;
  }
}