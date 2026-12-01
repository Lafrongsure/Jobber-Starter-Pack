import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/checklist/domain/checklist_data.dart';
import 'package:firstpay/features/checklist/domain/checklist_item.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  group('UserProfile', () {
    test('แปลงเป็น JSON แล้วกลับมาได้ค่าเดิม', () {
      const profile = UserProfile(
        name: 'ครีม',
        status: CareerStatus.working,
        monthlySalary: 28000,
        hasStudentLoan: true,
        needsMilitaryService: false,
      );

      final restored = UserProfile.fromJson(profile.toJson());

      expect(restored.name, 'ครีม');
      expect(restored.status, CareerStatus.working);
      expect(restored.monthlySalary, 28000);
      expect(restored.hasStudentLoan, isTrue);
      expect(restored.needsMilitaryService, isFalse);
    });

    test('ข้อมูลเสียหรือไม่ครบ ใช้ค่าเริ่มต้น', () {
      final restored = UserProfile.fromJson({'status': 'unknown'});

      expect(restored.status, CareerStatus.seeking);
      expect(restored.monthlySalary, 0);
    });
  });

  group('Checklist', () {
    test('id ของทุกข้อไม่ซ้ำกัน', () {
      final ids = checklistItems.map((item) => item.id).toList();

      expect(ids.toSet().length, ids.length);
    });

    test('ยังไม่มีโปรไฟล์ แสดงทุกข้อ', () {
      expect(
        itemsFor(checklistItems, null).length,
        checklistItems.length,
      );
    });

    test('ไม่มี กยศ. และไม่ต้องเกณฑ์ทหาร จะไม่เห็นข้อ กยศ. และทหาร', () {
      const profile = UserProfile(status: CareerStatus.working);

      final ids = itemsFor(checklistItems, profile)
          .map((item) => item.id)
          .toSet();

      expect(ids.contains('grad_student_loan'), isFalse);
      expect(ids.contains('grad_military'), isFalse);
      expect(ids.contains('start_contract'), isTrue);
    });

    test('คนหางานไม่เห็นข้อของคนทำงานแล้ว', () {
      const profile = UserProfile(
        status: CareerStatus.seeking,
        hasStudentLoan: true,
        needsMilitaryService: true,
      );

      final ids = itemsFor(checklistItems, profile)
          .map((item) => item.id)
          .toSet();

      expect(ids.contains('job_resume'), isTrue);
      expect(ids.contains('grad_military'), isTrue);
      expect(ids.contains('grad_student_loan'), isTrue);
      expect(ids.contains('start_student_loan'), isFalse);
      expect(ids.contains('month_payslip'), isFalse);
    });

    test('ระดับตามความคืบหน้า', () {
      expect(checklistLevel(0), contains('จบใหม่'));
      expect(checklistLevel(1), contains('มือโปร'));
    });
  });

  test('ข้อมูลโปรไฟล์เก่าที่เก็บเป็น isMale ยังใช้ได้', () {
    final restored = UserProfile.fromJson({'isMale': true});

    expect(restored.needsMilitaryService, isTrue);
  });
}
