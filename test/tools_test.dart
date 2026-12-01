import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/tools/domain/cost_of_living.dart';
import 'package:firstpay/features/tools/domain/freelance_tax_calculator.dart';
import 'package:firstpay/features/tools/domain/offer_comparison.dart';
import 'package:firstpay/features/tools/domain/ot_calculator.dart';
import 'package:firstpay/shared/utils/format.dart';

void main() {
  test('OT: เงินเดือน 30,000 → ชั่วโมงละ 125 บาท', () {
    final r = OtCalculator.calculate(
      monthlySalary: 30000,
      weekdayOtHours: 10,
      holidayWorkHours: 8,
      holidayOtHours: 2,
    );

    expect(r.hourlyWage, closeTo(125, 0.001));
    expect(r.weekdayOt, closeTo(1875, 0.001));
    expect(r.holidayWork, closeTo(1000, 0.001));
    expect(r.holidayOt, closeTo(750, 0.001));
    expect(r.total, closeTo(3625, 0.001));
  });

  test('ฟรีแลนซ์รายได้ 300,000 ถูกหัก 3% ไม่ถึงเกณฑ์เสียภาษี ได้คืนทั้งหมด', () {
    final r = FreelanceTaxCalculator.calculate(freelanceIncome: 300000);

    expect(r.withheld, closeTo(9000, 0.001));
    expect(r.taxableIncome, closeTo(140000, 0.001));
    expect(r.tax, 0);
    expect(r.isRefund, isTrue);
    expect(r.balance, closeTo(-9000, 0.001));
  });

  test('เทียบข้อเสนอ: เงินเดือนน้อยกว่าแต่มีโบนัสและ PVD ชนะได้', () {
    final results = OfferComparison.compare(
      const [
        JobOffer(name: 'A', monthlySalary: 30000),
        JobOffer(
          name: 'B',
          monthlySalary: 28000,
          bonusMonths: 2,
          employerPvdPercent: 5,
        ),
      ],
      year: 2026,
    );

    expect(results.first.offer.name, 'B');
    expect(results.first.realValuePerMonth, closeTo(32893.75, 0.01));
    expect(results.last.realValuePerMonth, closeTo(28960.42, 0.01));
  });

  test('ค่าครองชีพ: ค่าห้องเกิน 30% และเงินเก็บน้อยเกินไป', () {
    final r = CostOfLivingCalculator.calculate(
      netIncome: 25000,
      expenses: {'rent': 9000, 'food': 15000},
    );

    expect(r.leftover, 1000);
    expect(r.rentTooHigh, isTrue);
    expect(r.savingTooLow, isTrue);
  });

  test('formatNumber ใส่คอมมา', () {
    expect(formatNumber(1234567.4), '1,234,567');
    expect(formatNumber(999), '999');
    expect(formatNumber(-1500), '-1,500');
  });
}
