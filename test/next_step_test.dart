import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/checklist/domain/checklist_data.dart';
import 'package:firstpay/features/checklist/domain/checklist_item.dart';
import 'package:firstpay/features/checklist/domain/checklist_steps.dart';
import 'package:firstpay/features/dashboard/presentation/next_step_card.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  const profile = UserProfile(status: CareerStatus.seeking);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.completedTasks.value = <String>{};
    AppStorage.profile.value = profile;
  });
  tearDown(() => AppStorage.profile.value = null);

  testWidgets('การ์ดขั้นต่อไป: แสดงข้อแรกที่ยังไม่ทำ กดทำแล้วขยับไปข้อถัดไป และเปิดหน้ารายละเอียดได้', (tester) async {
    final items = itemsFor(checklistItems, profile);
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SingleChildScrollView(child: NextStepCard()))),
    );

    expect(find.text('ขั้นต่อไปของคุณ'), findsOneWidget);
    expect(find.text(items[0].title), findsOneWidget);
    expect(find.text('0/${items.length}'), findsOneWidget);

    await tester.tap(find.text('ทำแล้ว'));
    await tester.pumpAndSettle();
    expect(AppStorage.completedTasks.value, contains(items[0].id));
    expect(find.text('1/${items.length}'), findsOneWidget);
    expect(find.text(items[1].title), findsOneWidget);

    // กด "ดูวิธีทำ" เปิดหน้ารายละเอียด แล้วกด "ทำเสร็จแล้ว" กลับมา
    await tester.tap(find.text('ดูวิธีทำ'));
    await tester.pumpAndSettle();
    expect(find.text(items[1].detail), findsOneWidget);
    await tester.tap(find.text('ทำเสร็จแล้ว'));
    await tester.pumpAndSettle();
    expect(AppStorage.completedTasks.value, contains(items[1].id));
    expect(find.text('2/${items.length}'), findsOneWidget);
  });

  test('ทุกข้อในเช็กลิสต์มีวิธีทำทีละขั้น ทั้งไทยและอังกฤษ', () {
    for (final item in checklistItems) {
      final steps = checklistSteps[item.id];
      expect(steps, isNotNull, reason: item.id);
      expect(steps!.length, greaterThanOrEqualTo(3), reason: item.id);
      for (final step in steps) {
        expect(step.$1.trim(), isNotEmpty, reason: item.id);
        expect(step.$2.trim(), isNotEmpty, reason: item.id);
      }
    }
  });
}
