class NetSalaryCalculator {
  static double calculate({
    required double salary,
    required double bonus,
    required double overtime,
    required double socialSecurity,
    required double tax,
  }) {
    final totalIncome = salary + bonus + overtime;

    return totalIncome - socialSecurity - tax;
  }
}