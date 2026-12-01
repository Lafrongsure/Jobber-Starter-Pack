/// ค่าชดเชยเมื่อถูกเลิกจ้าง ตาม พ.ร.บ.คุ้มครองแรงงาน มาตรา 118
/// (ใช้กับกรณีเลิกจ้างที่ไม่เข้าข้อยกเว้นมาตรา 119)
class SeveranceCalculator {
  /// จำนวนวันค่าจ้างที่ได้รับ ตามอายุงาน (วัน)
  static int severanceDays(int daysOfService) {
    if (daysOfService < 120) return 0;
    if (daysOfService < 365) return 30;
    if (daysOfService < 365 * 3) return 90;
    if (daysOfService < 365 * 6) return 180;
    if (daysOfService < 365 * 10) return 240;
    if (daysOfService < 365 * 20) return 300;
    return 400;
  }

  /// อายุงานโดยประมาณ (วัน) จากปีและเดือน
  static int serviceDays({
    required int years,
    required int months,
  }) {
    return years * 365 + months * 30;
  }

  /// ค่าจ้างรายวันของคนได้เงินเดือน = เงินเดือน ÷ 30
  static double dailyWage(double monthlySalary) {
    return monthlySalary / 30;
  }

  static double calculate({
    required double monthlySalary,
    required int years,
    required int months,
  }) {
    final days = severanceDays(
      serviceDays(years: years, months: months),
    );

    return dailyWage(monthlySalary) * days;
  }

  /// ตารางสำหรับแสดงในแอป
  static const List<List<String>> table = [
    ['ไม่ถึง 120 วัน', 'ไม่ได้รับ'],
    ['120 วัน แต่ไม่ถึง 1 ปี', '30 วัน'],
    ['1 ปี แต่ไม่ถึง 3 ปี', '90 วัน'],
    ['3 ปี แต่ไม่ถึง 6 ปี', '180 วัน'],
    ['6 ปี แต่ไม่ถึง 10 ปี', '240 วัน'],
    ['10 ปี แต่ไม่ถึง 20 ปี', '300 วัน'],
    ['20 ปีขึ้นไป', '400 วัน'],
  ];
}
