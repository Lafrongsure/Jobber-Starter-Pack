import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/labor/domain/severance_calculator.dart';
import 'package:firstpay/features/social_security/domain/social_security_calculator.dart';
import 'package:firstpay/features/tax/domain/tax_calculator.dart';
import 'package:firstpay/features/tax/domain/tax_deduction_planner.dart';
import 'package:firstpay/features/tax/domain/tax_profile.dart';

void main() {
  group('SocialSecurityCalculator', () {
    test('ใช้เพดาน 15,000 ก่อนปี 2026', () {
      expect(
        SocialSecurityCalculator.calculate(30000, year: 2025),
        closeTo(750, 0.001),
      );
    });

    test('ใช้เพดาน 17,500 ในปี 2026–2028', () {
      expect(
        SocialSecurityCalculator.calculate(30000, year: 2026),
        closeTo(875, 0.001),
      );
    });

    test('ใช้เพดาน 23,000 ตั้งแต่ปี 2032', () {
      expect(
        SocialSecurityCalculator.calculate(30000, year: 2032),
        closeTo(1150, 0.001),
      );
    });

    test('ค่าจ้างต่ำกว่า 1,650 ใช้ฐานขั้นต่ำ', () {
      expect(
        SocialSecurityCalculator.calculate(1000, year: 2026),
        closeTo(82.5, 0.001),
      );
    });
  });

  group('TaxCalculator', () {
    test('เงินเดือน 30,000 หักค่าใช้จ่าย ลดหย่อนส่วนตัว และประกันสังคม', () {
      const profile = TaxProfile(
        taxYear: 2026,
        socialSecurityDeduction: 10500,
      );

      // 360,000 - 100,000 - 60,000 - 10,500 = 189,500
      expect(
        TaxCalculator.calculateTaxableIncome(
          annualIncome: 360000,
          profile: profile,
        ),
        189500,
      );

      // (189,500 - 150,000) x 5% = 1,975
      expect(
        TaxCalculator.calculateTax(
          annualIncome: 360000,
          profile: profile,
        ),
        closeTo(1975, 0.01),
      );
    });

    test('เงินได้สุทธิไม่เกิน 150,000 ไม่เสียภาษี', () {
      const profile = TaxProfile(taxYear: 2026);

      expect(
        TaxCalculator.calculateTax(
          annualIncome: 300000,
          profile: profile,
        ),
        0,
      );
    });
  });

  group('SeveranceCalculator', () {
    test('อายุงานไม่ถึง 120 วัน ไม่ได้ค่าชดเชย', () {
      expect(SeveranceCalculator.severanceDays(100), 0);
    });

    test('อายุงาน 2 ปี ได้ 90 วัน', () {
      expect(
        SeveranceCalculator.calculate(
          monthlySalary: 30000,
          years: 2,
          months: 0,
        ),
        closeTo(90000, 0.01),
      );
    });

    test('อายุงาน 20 ปีขึ้นไป ได้ 400 วัน', () {
      expect(SeveranceCalculator.severanceDays(365 * 20), 400);
    });
  });

  group('TaxDeductionPlanner', () {
    test('ซื้อ RMF 20,000 ที่รายได้ 360,000 ประหยัดภาษี 1,000', () {
      final result = TaxDeductionPlanner.plan(
        const DeductionInput(
          annualIncome: 360000,
          socialSecurity: 10500,
          rmf: 20000,
        ),
        year: 2026,
      );

      expect(result.taxBefore, closeTo(1975, 0.01));
      expect(result.taxAfter, closeTo(975, 0.01));
      expect(result.saved, closeTo(1000, 0.01));
      expect(result.marginalRate, 0.05);
    });

    test('ประกันสุขภาพรวมกับประกันชีวิตไม่เกิน 100,000', () {
      final result = TaxDeductionPlanner.plan(
        const DeductionInput(
          annualIncome: 1000000,
          lifeInsurance: 90000,
          healthInsurance: 25000,
        ),
        year: 2026,
      );

      final health = result.lines.firstWhere(
        (line) => line.label == 'ประกันสุขภาพตัวเอง',
      );

      expect(health.allowed, closeTo(10000, 0.01));
      expect(health.isCapped, isTrue);
    });

    test('PVD + RMF รวมกันไม่เกิน 500,000', () {
      final result = TaxDeductionPlanner.plan(
        const DeductionInput(
          annualIncome: 4000000,
          providentFund: 500000,
          rmf: 100000,
        ),
        year: 2026,
      );

      final rmf = result.lines.firstWhere(
        (line) => line.label == 'RMF',
      );

      expect(rmf.allowed, 0);
      expect(result.rmfRoom, 0);
    });

    test('รายได้ไม่ถึงเกณฑ์ ไม่ต้องเสียภาษี', () {
      final result = TaxDeductionPlanner.plan(
        const DeductionInput(annualIncome: 250000),
        year: 2026,
      );

      expect(result.taxBefore, 0);
    });
  });

  group('TaxCalculator.marginalRate', () {
    test('ขั้นภาษีตามเงินได้สุทธิ', () {
      expect(TaxCalculator.marginalRate(150000), 0);
      expect(TaxCalculator.marginalRate(200000), 0.05);
      expect(TaxCalculator.marginalRate(600000), 0.15);
    });
  });
}
