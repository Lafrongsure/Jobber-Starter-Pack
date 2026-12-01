class ExpenseItem {
  final String id;
  final String emoji;
  final String label;
  final double defaultAmount;
  final String hint;

  const ExpenseItem({
    required this.id,
    required this.emoji,
    required this.label,
    required this.defaultAmount,
    required this.hint,
  });
}

/// ค่าเริ่มต้นเป็นตัวอย่างคร่าว ๆ ของการอยู่หอในกรุงเทพฯ ผู้ใช้ปรับเองได้
const List<ExpenseItem> livingExpenses = [
  ExpenseItem(
    id: 'rent',
    emoji: '🏠',
    label: 'ค่าห้อง/หอพัก',
    defaultAmount: 6000,
    hint: 'หอใกล้รถไฟฟ้ามักแพงกว่า',
  ),
  ExpenseItem(
    id: 'utilities',
    emoji: '💡',
    label: 'ค่าน้ำ ค่าไฟ',
    defaultAmount: 1000,
    hint: 'หอมักคิดค่าไฟแพงกว่าการไฟฟ้า',
  ),
  ExpenseItem(
    id: 'transport',
    emoji: '🚇',
    label: 'ค่าเดินทาง',
    defaultAmount: 2000,
    hint: 'รถไฟฟ้า รถเมล์ วินมอเตอร์ไซค์',
  ),
  ExpenseItem(
    id: 'food',
    emoji: '🍜',
    label: 'ค่าอาหาร',
    defaultAmount: 6000,
    hint: 'ประมาณวันละ 200 บาท',
  ),
  ExpenseItem(
    id: 'phone',
    emoji: '📱',
    label: 'โทรศัพท์และอินเทอร์เน็ต',
    defaultAmount: 600,
    hint: '',
  ),
  ExpenseItem(
    id: 'other',
    emoji: '🛍️',
    label: 'ของใช้และอื่น ๆ',
    defaultAmount: 2000,
    hint: 'ของใช้ส่วนตัว สังสรรค์',
  ),
  ExpenseItem(
    id: 'debt',
    emoji: '💳',
    label: 'ผ่อนหนี้ (กยศ. บัตร ฯลฯ)',
    defaultAmount: 0,
    hint: '',
  ),
];

class LivingCostResult {
  final double netIncome;
  final double totalExpenses;
  final double rent;

  const LivingCostResult({
    required this.netIncome,
    required this.totalExpenses,
    required this.rent,
  });

  double get leftover => netIncome - totalExpenses;

  double get savingRate => netIncome <= 0 ? 0 : leftover / netIncome;

  double get rentRatio => netIncome <= 0 ? 0 : rent / netIncome;

  /// ค่าห้องไม่ควรเกินประมาณ 30% ของรายได้สุทธิ
  bool get rentTooHigh => rentRatio > 0.3;

  /// ควรเหลือเก็บอย่างน้อย 10–20%
  bool get savingTooLow => savingRate < 0.1;
}

class CostOfLivingCalculator {
  static LivingCostResult calculate({
    required double netIncome,
    required Map<String, double> expenses,
  }) {
    final total = expenses.values.fold<double>(0, (sum, v) => sum + v);

    return LivingCostResult(
      netIncome: netIncome,
      totalExpenses: total,
      rent: expenses['rent'] ?? 0,
    );
  }
}
