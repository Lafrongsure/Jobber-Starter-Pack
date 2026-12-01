import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/checklist/domain/calendar_link.dart';
import 'package:firstpay/features/checklist/domain/deadline_reminder.dart';
import 'package:firstpay/features/onboarding/presentation/onboarding_page.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  final fileTax = deadlineReminders.firstWhere((r) => r.id == 'file_tax');

  group('เพิ่มลงปฏิทิน', () {
    test('ยังไม่ถึงวันหมดเขต ใช้ปีนี้ เลยแล้วใช้ปีหน้า', () {
      expect(nextDeadline(fileTax, DateTime(2027, 2, 1)), DateTime(2027, 4, 8));
      expect(nextDeadline(fileTax, DateTime(2027, 4, 8)), DateTime(2027, 4, 8));
      expect(nextDeadline(fileTax, DateTime(2026, 12, 1)), DateTime(2027, 4, 8));
      expect(nextDeadline(fileTax, DateTime(2027, 4, 9)), DateTime(2028, 4, 8));
    });

    test('ลิงก์ Google Calendar เป็นนัดทั้งวัน วนทุกปี', () {
      final uri = googleCalendarUri(fileTax, DateTime(2026, 12, 1));

      expect(uri.host, 'calendar.google.com');
      expect(uri.queryParameters['action'], 'TEMPLATE');
      expect(uri.queryParameters['dates'], '20270408/20270409');
      expect(uri.queryParameters['recur'], 'RRULE:FREQ=YEARLY');
      expect(uri.queryParameters['text'], contains(fileTax.title));

      final english = googleCalendarUri(fileTax, DateTime(2026, 12, 1), english: true);
      expect(english.queryParameters['text'], contains(fileTax.titleEn));
    });

    test('แสดงวันที่เป็น พ.ศ. ในภาษาไทย', () {
      expect(formatShortDate(DateTime(2027, 4, 8)), '8 เม.ย. 2570');
      expect(formatShortDate(DateTime(2027, 4, 8), english: true), '8 Apr 2027');
    });
  });

  group('หน้าแนะนำครั้งแรก', () {
    setUp(() {
      AppStorage.profile.value = null;
      AppStorage.onboardingDone.value = true;
    });

    test('ผู้ใช้ใหม่ต้องเห็นหน้าแนะนำ ผู้ใช้เดิมที่มีโปรไฟล์ไม่ต้องเห็น', () async {
      SharedPreferences.setMockInitialValues({});
      await AppStorage.load();
      expect(AppStorage.onboardingDone.value, isFalse);

      SharedPreferences.setMockInitialValues({
        'user_profile': '{"name":"Cream","status":"working"}',
      });
      await AppStorage.load();
      expect(AppStorage.onboardingDone.value, isTrue);
    });

    testWidgets('กรอกข้อมูลแล้วบันทึกโปรไฟล์ และจำว่าดูแล้ว', (tester) async {
      SharedPreferences.setMockInitialValues({});
      AppStorage.onboardingDone.value = false;
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      bool? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  result = await Navigator.of(context).push<bool>(
                    MaterialPageRoute(builder: (_) => const OnboardingPage()),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text('ยินดีต้อนรับสู่ Jobber Starter Pack'), findsOneWidget);
      await tester.tap(find.text('ถัดไป'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'ครีม');
      await tester.tap(find.text('ทำงานประจำแล้ว'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ถัดไป'));
      await tester.pumpAndSettle();

      expect(AppStorage.profile.value?.name, 'ครีม');
      expect(AppStorage.profile.value?.status, CareerStatus.working);

      await tester.tap(find.text('ไปที่เช็กลิสต์'));
      await tester.pumpAndSettle();

      expect(result, isTrue);
      expect(AppStorage.onboardingDone.value, isTrue);
    });
  });
}
