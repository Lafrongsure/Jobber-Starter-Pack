import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/core/config/thai_rates.dart';
import 'package:firstpay/shared/utils/format.dart';

/// กันลืม: ตัวเลขที่ AI ใช้ตอบ (backend/knowledge.md)
/// ต้องตรงกับตัวเลขที่แอปใช้คำนวณ (thai_rates.dart)
void main() {
  final knowledge = File('backend/knowledge.md').readAsStringSync();

  void expectMentioned(String label, double value) {
    expect(
      knowledge.contains(formatNumber(value)),
      isTrue,
      reason: 'knowledge.md ไม่มีตัวเลข $label (${formatNumber(value)}) '
          'แก้ backend/knowledge.md ให้ตรงกับ thai_rates.dart',
    );
  }

  test('ปีภาษีและวันที่ตรวจสอบตรงกัน', () {
    expect(knowledge, contains('ปีภาษี ${ThaiRates.taxYearBE}'));
    expect(knowledge, contains(ThaiRates.lastReviewed));
  });

  test('ขั้นภาษีตรงกัน', () {
    for (final bracket in ThaiRates.taxBrackets) {
      if (bracket[0].isFinite) {
        expectMentioned('ขั้นภาษี', bracket[0]);
      }
      expect(
        knowledge,
        contains('${(bracket[1] * 100).round()}%'),
        reason: 'ไม่มีอัตรา ${(bracket[1] * 100).round()}%',
      );
    }
  });

  test('ค่าลดหย่อนและเพดานตรงกัน', () {
    expectMentioned('ค่าใช้จ่ายสูงสุด', ThaiRates.employmentExpenseCap);
    expectMentioned('ลดหย่อนส่วนตัว', ThaiRates.personalAllowance);
    expectMentioned('เลี้ยงดูพ่อแม่', ThaiRates.parentAllowance);
    expectMentioned('ประกันชีวิต', ThaiRates.lifeInsuranceCap);
    expectMentioned('ประกันสุขภาพ', ThaiRates.healthInsuranceCap);
    expectMentioned('ประกันสุขภาพพ่อแม่', ThaiRates.parentsHealthInsuranceCap);
    expectMentioned('กลุ่มเกษียณ', ThaiRates.retirementGroupCap);
    expectMentioned('Thai ESG', ThaiRates.thaiEsgCap);
    expectMentioned('ดอกเบี้ยบ้าน', ThaiRates.homeLoanInterestCap);
  });

  test('เพดานประกันสังคมตรงกัน', () {
    expectMentioned('ค่าจ้างขั้นต่ำ', ThaiRates.socialSecurityMinWage);
    for (final ceiling in ThaiRates.socialSecurityWageCeilings) {
      expectMentioned('เพดานค่าจ้าง', ceiling[1]);
      expectMentioned(
        'เงินสมทบสูงสุด',
        ceiling[1] * ThaiRates.socialSecurityRate,
      );
    }
  });
}
