/// ค่าล่วงเวลาและค่าทำงานในวันหยุด ตาม พ.ร.บ.คุ้มครองแรงงาน มาตรา 61–63
/// สำหรับลูกจ้างรายเดือน (มีสิทธิได้ค่าจ้างในวันหยุดอยู่แล้ว)
class OtResult {
  final double hourlyWage;
  final double weekdayOt;
  final double holidayWork;
  final double holidayOt;

  const OtResult({
    required this.hourlyWage,
    required this.weekdayOt,
    required this.holidayWork,
    required this.holidayOt,
  });

  double get total => weekdayOt + holidayWork + holidayOt;
}

class OtCalculator {
  /// OT วันทำงาน ไม่น้อยกว่า 1.5 เท่า (มาตรา 61)
  static const double weekdayOtRate = 1.5;

  /// ทำงานในวันหยุด (ในเวลาทำงานปกติ) ลูกจ้างรายเดือนได้เพิ่มอีกไม่น้อยกว่า 1 เท่า (มาตรา 62)
  static const double holidayWorkRate = 1.0;

  /// OT ในวันหยุด ไม่น้อยกว่า 3 เท่า (มาตรา 63)
  static const double holidayOtRate = 3.0;

  /// ค่าจ้างรายชั่วโมง = เงินเดือน ÷ 30 ÷ ชั่วโมงทำงานต่อวัน
  static double hourlyWage(
    double monthlySalary, {
    double hoursPerDay = 8,
  }) {
    if (monthlySalary <= 0 || hoursPerDay <= 0) return 0;
    return monthlySalary / 30 / hoursPerDay;
  }

  static OtResult calculate({
    required double monthlySalary,
    double hoursPerDay = 8,
    double weekdayOtHours = 0,
    double holidayWorkHours = 0,
    double holidayOtHours = 0,
  }) {
    final hourly = hourlyWage(
      monthlySalary,
      hoursPerDay: hoursPerDay,
    );

    return OtResult(
      hourlyWage: hourly,
      weekdayOt: hourly * weekdayOtRate * weekdayOtHours,
      holidayWork: hourly * holidayWorkRate * holidayWorkHours,
      holidayOt: hourly * holidayOtRate * holidayOtHours,
    );
  }
}
