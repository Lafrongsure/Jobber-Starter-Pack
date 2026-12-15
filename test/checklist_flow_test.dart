import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/features/checklist/domain/checklist_data.dart';
import 'package:firstpay/features/checklist/domain/checklist_item.dart';
import 'package:firstpay/features/checklist/presentation/checklist_page.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppStorage.completedTasks.value = <String>{};
    AppStorage.profile.value = const UserProfile(status: CareerStatus.furtherStudy);
  });
  tearDown(() => AppStorage.profile.value = null);

  testWidgets('เลือก "เรียนต่อ" แล้วบอกว่ากรองอยู่ กดดูทั้งหมดได้ และมีทางไปต่อท้ายหน้า', (tester) async {
    var openedHome = false;
    await tester.pumpWidget(
      MaterialApp(home: ChecklistPage(onOpenHome: () => openedHome = true)),
    );

    const profile = UserProfile(status: CareerStatus.furtherStudy);
    final mine = itemsFor(checklistItems, profile).length;
    expect(find.text('ทำแล้ว 0 จาก $mine ข้อ'), findsOneWidget);
    expect(find.textContaining('แสดงเฉพาะ $mine ข้อ'), findsOneWidget);

    await tester.tap(find.text('ดูทั้งหมด'));
    await tester.pump();
    expect(find.text('ทำแล้ว 0 จาก ${checklistItems.length} ข้อ'), findsOneWidget);

    final next = find.text('ไปดูเครื่องมือทั้งหมด');
    await tester.scrollUntilVisible(next, 300);
    await tester.ensureVisible(next);
    await tester.pumpAndSettle();
    await tester.tap(next);
    expect(openedHome, isTrue);
  });
}
