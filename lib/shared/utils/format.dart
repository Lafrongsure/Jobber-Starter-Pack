/// แสดงตัวเลขแบบมีคอมมา เช่น 1234567.8 → "1,234,568"
String formatNumber(double value) {
  final negative = value < 0;
  final digits = value.abs().round().toString();
  final buffer = StringBuffer();

  for (var i = 0; i < digits.length; i++) {
    final fromEnd = digits.length - i;
    buffer.write(digits[i]);
    if (fromEnd > 1 && fromEnd % 3 == 1) {
      buffer.write(',');
    }
  }

  return '${negative ? '-' : ''}$buffer';
}

String formatBaht(double value) => '${formatNumber(value)} บาท';

/// อ่านตัวเลขจากช่องกรอก (รองรับคอมมา) อ่านไม่ได้ = 0
double parseNumber(String text) {
  return double.tryParse(text.replaceAll(',', '').trim()) ?? 0;
}
