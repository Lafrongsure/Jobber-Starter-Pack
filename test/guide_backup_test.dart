import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/guide/domain/guide_data.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';
import 'package:firstpay/features/tools/domain/unemployment_calculator.dart';

void main() {
  group('เงินทดแทนว่างงาน', () {
    test('ถูกเลิกจ้าง เงินเดือน 30,000 ได้ 50% ของเพดาน 17,500 นาน 180 วัน', () {
      final r = UnemploymentCalculator.calculate(
        monthlySalary: 30000,
        reason: LeaveReason.laidOff,
        contributionMonths: 12,
        year: 2026,
      );

      expect(r.eligible, isTrue);
      expect(r.perMonth, closeTo(8750, 0.01));
      expect(r.maxDays, 180);
      expect(r.total, closeTo(52500, 0.01));
    });

    test('ลาออกเอง เงินเดือน 15,000 ได้ 30% นาน 90 วัน', () {
      final r = UnemploymentCalculator.calculate(
        monthlySalary: 15000,
        reason: LeaveReason.resigned,
        contributionMonths: 8,
        year: 2026,
      );

      expect(r.perMonth, closeTo(4500, 0.01));
      expect(r.maxDays, 90);
    });

    test('ส่งเงินสมทบไม่ถึง 6 เดือน ไม่มีสิทธิ', () {
      final r = UnemploymentCalculator.calculate(
        monthlySalary: 20000,
        reason: LeaveReason.laidOff,
        contributionMonths: 4,
        year: 2026,
      );

      expect(r.eligible, isFalse);
      expect(r.perMonth, 0);
    });
  });

  test('ค้นหาศัพท์ที่ทำงาน', () {
    expect(searchGlossary('kpi').map((t) => t.term), contains('KPI'));
    expect(searchGlossary('ทวิ').length, greaterThanOrEqualTo(1));
    expect(searchGlossary('').length, glossaryTerms.length);
  });

  test('ลิงก์ทางการทุกอันเป็น https หรือเบอร์โทร', () {
    for (final group in linkGroups) {
      for (final link in group.links) {
        expect(
          link.url.startsWith('https://') || link.url.startsWith('tel:'),
          isTrue,
          reason: link.url,
        );
      }
    }
  });

  group('สำรอง / ย้ายข้อมูล', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      AppStorage.profile.value = null;
      AppStorage.completedTasks.value = <String>{};
      AppStorage.savedInputs = {};
      AppStorage.resume = null;
      AppStorage.themeMode.value = ThemeMode.system;
    });

    test('สำรองแล้วนำกลับมา ได้ข้อมูลเหมือนเดิม', () async {
      await AppStorage.saveProfile(
        const UserProfile(
          name: 'ครีม',
          status: CareerStatus.working,
          monthlySalary: 28000,
        ),
      );
      await AppStorage.setTaskDone('grad_documents', true);
      await AppStorage.saveInputs('salary', {'salary': '28000'});
      await AppStorage.saveThemeMode(ThemeMode.dark);

      final backup = AppStorage.exportBackup();

      // จำลองเครื่องใหม่ที่ยังไม่มีข้อมูล
      SharedPreferences.setMockInitialValues({});
      AppStorage.profile.value = null;
      AppStorage.completedTasks.value = <String>{};
      AppStorage.savedInputs = {};
      AppStorage.themeMode.value = ThemeMode.system;

      await AppStorage.importBackup(backup);

      expect(AppStorage.profile.value?.name, 'ครีม');
      expect(AppStorage.profile.value?.status, CareerStatus.working);
      expect(AppStorage.completedTasks.value, contains('grad_documents'));
      expect(AppStorage.savedInputs['salary']?['salary'], '28000');
      expect(AppStorage.themeMode.value, ThemeMode.dark);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('user_profile'), contains('ครีม'));
    });

    test('ข้อความที่ไม่ใช่ข้อมูลสำรอง ถูกปฏิเสธ และข้อมูลเดิมไม่เปลี่ยน', () async {
      await AppStorage.saveProfile(const UserProfile(name: 'เดิม'));

      await expectLater(
        AppStorage.importBackup('สวัสดี'),
        throwsA(isA<FormatException>()),
      );
      await expectLater(
        AppStorage.importBackup('{"app":"other"}'),
        throwsA(isA<FormatException>()),
      );

      expect(AppStorage.profile.value?.name, 'เดิม');
    });
  });
}
