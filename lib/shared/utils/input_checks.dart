import 'package:flutter/widgets.dart';

import '../../core/config/thai_rates.dart';
import '../../core/i18n/app_language.dart';
import '../../features/social_security/domain/social_security_calculator.dart';
import 'format.dart';

/// ตรวจค่าที่กรอกแบบ "เตือน ไม่บล็อก": คืนข้อความเตือน หรือ null ถ้าปกติ
/// แอปยังคำนวณต่อได้เสมอ ข้อความแค่บอกว่าตัวเลขนี้แปลก และเพราะอะไร
typedef InputCheck = String? Function(double value);

class InputChecks {
  InputChecks._();

  static String _baht(double v) => formatBaht(v);

  /// เงินเดือนต่อเดือน
  static InputCheck monthlySalary(BuildContext context) => (v) {
        if (v <= 0) return null;
        final minMonthly = ThaiRates.minimumDailyWageLow * 30;
        if (v < minMonthly) {
          return context.tr(
            'ต่ำกว่าค่าแรงขั้นต่ำ (วันละ ${ThaiRates.minimumDailyWageLow.round()}–${ThaiRates.minimumDailyWageHigh.round()} บาท ตามจังหวัด ≈ ${_baht(minMonthly)}/เดือน) ถ้าเป็นงานเต็มเวลา ลองเช็กกับนายจ้าง',
            'Below the minimum wage (${ThaiRates.minimumDailyWageLow.round()}–${ThaiRates.minimumDailyWageHigh.round()} baht/day by province ≈ ${_baht(minMonthly)}/month). For a full-time job, check with your employer.',
          );
        }
        if (v > 500000) {
          return context.tr(
            'ตัวเลขสูงมาก ช่องนี้คือเงินเดือน "ต่อเดือน" ใส่ยอดทั้งปีหรือเปล่า',
            'Very high. This is a MONTHLY salary; did you enter a yearly amount?',
          );
        }
        return null;
      };

  /// รายได้ทั้งปี
  static InputCheck annualIncome(BuildContext context) => (v) {
        if (v <= 0) return null;
        if (v < 60000) {
          return context.tr(
            'ดูเหมือนเงินเดือนต่อเดือน ช่องนี้คือรายได้ "ทั้งปี" ถ้าใช่ ให้คูณ 12 ก่อน',
            'This looks like a monthly salary. This field is YEARLY income; multiply by 12 first.',
          );
        }
        if (v > 20000000) {
          return context.tr('ตัวเลขสูงผิดปกติ ลองเช็กจำนวนหลักอีกครั้ง', 'Unusually high. Check the number of digits.');
        }
        return null;
      };

  /// ประกันสังคมทั้งปี
  static InputCheck socialSecurityYear(BuildContext context) => (v) {
        if (v <= 0) return null;
        final maxYear = SocialSecurityCalculator.maximumSalaryBaseFor() *
            ThaiRates.socialSecurityRate *
            12;
        if (v > maxYear + 1) {
          return context.tr(
            'เกินยอดที่ถูกหักได้สูงสุดทั้งปี (${_baht(maxYear)}) ลองเช็กว่าใส่ยอดต่อปี ไม่ใช่รวมส่วนของนายจ้าง',
            'More than the yearly maximum (${_baht(maxYear)}). Enter only your own share for the year.',
          );
        }
        return null;
      };

  /// ชั่วโมงทำงานปกติต่อวัน
  static InputCheck workHoursPerDay(BuildContext context) => (v) {
        if (v <= 0) return null;
        if (v > 8) {
          return context.tr(
            'เกินเวลาทำงานปกติตามกฎหมาย 8 ชม./วัน (มาตรา 23) ชั่วโมงที่เกินควรนับเป็น OT และได้ค่าล่วงเวลา',
            'Over the legal 8 normal hours a day (section 23). Hours beyond that should count as paid overtime.',
          );
        }
        if (v < 4) {
          return context.tr('น้อยกว่างานเต็มเวลาทั่วไป ถ้าเป็นงานพาร์ตไทม์ไม่เป็นไร', 'Less than a typical full-time day. Fine for part-time work.');
        }
        return null;
      };

  /// ชั่วโมง OT ต่อเดือน
  static InputCheck otHoursPerMonth(BuildContext context) => (v) {
        if (v > 156) {
          return context.tr(
            'กฎหมายให้ทำ OT รวมไม่เกิน 36 ชม./สัปดาห์ (ประมาณ 156 ชม./เดือน) ถ้าทำเกินจริง ปรึกษาสายด่วน 1546 ได้',
            'The law caps overtime at 36 hours a week (about 156 a month). If you really work more, you can call the 1546 hotline.',
          );
        }
        return null;
      };

  /// จำนวนเดือนที่ส่งประกันสังคมใน 15 เดือนก่อนออก
  static InputCheck contributionMonths(BuildContext context) => (v) {
        if (v > ThaiRates.unemploymentLookbackMonths) {
          return context.tr(
            'นับเฉพาะใน ${ThaiRates.unemploymentLookbackMonths} เดือนก่อนออกจากงาน ใส่ได้สูงสุด ${ThaiRates.unemploymentLookbackMonths}',
            'Only the ${ThaiRates.unemploymentLookbackMonths} months before leaving count, so the maximum is ${ThaiRates.unemploymentLookbackMonths}.',
          );
        }
        return null;
      };

  /// โบนัส (กี่เดือน)
  static InputCheck bonusMonths(BuildContext context) => (v) {
        if (v > 12) {
          return context.tr(
            'โบนัสเกิน 12 เดือน ช่องนี้ใส่เป็น "จำนวนเดือน" ไม่ใช่จำนวนเงิน ใช่ไหม',
            'More than 12 months. This field is a NUMBER OF MONTHS, not an amount of money.',
          );
        }
        return null;
      };

  /// PVD ที่บริษัทสมทบ (%)
  static InputCheck employerPvdPercent(BuildContext context) => (v) {
        if (v > 15) {
          return context.tr(
            'ส่วนใหญ่บริษัทสมทบ 2–15% ตัวเลขนี้สูงผิดปกติ ใส่เป็นเปอร์เซ็นต์ (เช่น 5) ใช่ไหม',
            'Employers usually add 2–15%. This is unusually high; enter a percentage such as 5.',
          );
        }
        return null;
      };

  /// ค่าลดหย่อนที่มีเพดานเป็นบาท
  static InputCheck capped(BuildContext context, double cap) => (v) {
        if (v > cap) {
          return context.tr(
            'ใช้ลดหย่อนได้สูงสุด ${_baht(cap)} ส่วนที่เกินแอปจะไม่นับ',
            'You can deduct at most ${_baht(cap)}. The app ignores the rest.',
          );
        }
        return null;
      };

  /// ค่าลดหย่อนที่มีเพดานเป็นสัดส่วนของรายได้ (อ่านรายได้ตอนตรวจ)
  static InputCheck percentOfIncome(
    BuildContext context,
    double rate,
    double Function() income, {
    double? cap,
  }) =>
      (v) {
        final limit = income() * rate;
        final effective = cap == null ? limit : (limit < cap ? limit : cap);
        if (income() > 0 && v > effective) {
          return context.tr(
            'ใช้ลดหย่อนได้ไม่เกิน ${(rate * 100).round()}% ของรายได้${cap == null ? '' : ' และไม่เกิน ${_baht(cap)}'} (ตอนนี้ ≈ ${_baht(effective)}) ส่วนที่เกินแอปจะไม่นับ',
            'You can deduct at most ${(rate * 100).round()}% of income${cap == null ? '' : ', up to ${_baht(cap)}'} (≈ ${_baht(effective)} now). The app ignores the rest.',
          );
        }
        return null;
      };

  /// ภาษีหัก ณ ที่จ่าย เทียบกับรายได้ฟรีแลนซ์
  static InputCheck withholding(BuildContext context, double Function() income) => (v) {
        final i = income();
        if (i > 0 && v > i * 0.15) {
          return context.tr(
            'มากกว่าปกติ (ส่วนใหญ่ถูกหัก 3% ของรายได้) ใส่ยอด "ภาษีที่ถูกหัก" ไม่ใช่ยอดรายได้ ใช่ไหม',
            'Higher than usual (clients normally withhold 3%). Enter the TAX withheld, not the income.',
          );
        }
        return null;
      };

  /// เงินที่ได้รับจริงต่อเดือน
  static InputCheck takeHome(BuildContext context) => (v) {
        if (v <= 0) return null;
        if (v < 5000) {
          return context.tr('น้อยผิดปกติสำหรับรายได้ต่อเดือน ลองเช็กตัวเลขอีกครั้ง', 'Unusually low for a monthly income. Double-check the number.');
        }
        if (v > 500000) {
          return context.tr('สูงมาก ช่องนี้คือรายได้ "ต่อเดือน" ใส่ยอดทั้งปีหรือเปล่า', 'Very high. This is MONTHLY income; did you enter a yearly amount?');
        }
        return null;
      };
}
