import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/checklist/domain/deadline_reminder.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  const worker = UserProfile(status: CareerStatus.working);
  const seekerMaleWithLoan = UserProfile(
    status: CareerStatus.seeking,
    needsMilitaryService: true,
    hasStudentLoan: true,
  );

  List<String> idsOn(DateTime date, UserProfile? profile) {
    return activeReminders(date, profile).map((r) => r.id).toList();
  }

  test('ธันวาคม: เตือนวางแผนลดหย่อนสำหรับคนมีรายได้', () {
    expect(idsOn(DateTime(2026, 12, 1), worker), ['year_end_deduction']);
  });

  test('คนหางานไม่เห็นเตือนเรื่องภาษี', () {
    expect(idsOn(DateTime(2026, 12, 1), seekerMaleWithLoan), isEmpty);
  });

  test('ต้นมกราคม: เตือน 50 ทวิ และยื่นภาษี เรียงจากใกล้ครบกำหนดก่อน', () {
    expect(
      idsOn(DateTime(2027, 1, 10), worker),
      ['request_50_tawi', 'file_tax'],
    );
  });

  test('เมษายน: เตือนตรวจเลือกทหารเฉพาะคนที่ยังต้องเกณฑ์', () {
    expect(
      idsOn(DateTime(2027, 4, 5), seekerMaleWithLoan),
      ['military_selection'],
    );
    expect(
      idsOn(DateTime(2027, 4, 5), worker).contains('military_selection'),
      isFalse,
    );
  });

  test('วันสุดท้ายยังเตือนอยู่ วันถัดไปไม่เตือนแล้ว', () {
    final loan = deadlineReminders.firstWhere(
      (r) => r.id == 'student_loan_payment',
    );

    expect(loan.isActiveOn(DateTime(2027, 7, 5)), isTrue);
    expect(loan.daysLeft(DateTime(2027, 7, 5)), 0);
    expect(loan.isActiveOn(DateTime(2027, 7, 6)), isFalse);
  });

  test('ยังไม่มีโปรไฟล์: ไม่แสดงเรื่องเฉพาะกลุ่ม', () {
    expect(
      idsOn(DateTime(2027, 4, 5), null).contains('military_selection'),
      isFalse,
    );
  });
}
