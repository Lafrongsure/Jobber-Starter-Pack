import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/core/theme/app_palette.dart';
import 'package:firstpay/shared/widgets/palette_picker.dart';

void main() {
  test('สร้างธีมได้ทุกชุดสี ทั้งโหมดสว่างและมืด', () {
    for (final palette in AppPalette.values) {
      for (final brightness in Brightness.values) {
        final theme = buildAppTheme(palette, brightness);
        expect(theme.colorScheme.brightness, brightness);
      }
      expect(
        buildAppTheme(palette, Brightness.light).colorScheme.surface,
        Color(palette.background),
      );
    }
  });

  test('ค่าเริ่มต้นเป็นสีพีช และจำสีที่เลือกไว้', () async {
    SharedPreferences.setMockInitialValues({});
    await AppStorage.load();
    expect(AppStorage.palette.value, AppPalette.peach);

    await AppStorage.savePalette(AppPalette.mint);
    await AppStorage.load();
    expect(AppStorage.palette.value, AppPalette.mint);

    expect(AppPalette.fromName('unknown'), AppPalette.peach);
  });

  test('สำรองข้อมูลแล้วนำกลับมา สีที่เลือกตามมาด้วย', () async {
    SharedPreferences.setMockInitialValues({});
    await AppStorage.savePalette(AppPalette.lavender);
    final backup = AppStorage.exportBackup();

    await AppStorage.savePalette(AppPalette.peach);
    await AppStorage.importBackup(backup);
    expect(AppStorage.palette.value, AppPalette.lavender);
  });

  test('สีจากวงล้อ: จำไว้ เลือกสีแนะนำแล้วยกเลิก และติดไปกับไฟล์สำรอง', () async {
    SharedPreferences.setMockInitialValues({});
    await AppStorage.load();
    expect(AppStorage.customColor.value, isNull);

    final teal = colorFromHue(180).toARGB32();
    await AppStorage.saveCustomColor(teal);
    await AppStorage.load();
    expect(AppStorage.customColor.value, teal);

    final backup = AppStorage.exportBackup();
    await AppStorage.savePalette(AppPalette.sky);
    expect(AppStorage.customColor.value, isNull);

    await AppStorage.importBackup(backup);
    expect(AppStorage.customColor.value, teal);

    // ธีมจากสีเองสร้างได้
    final theme = buildAppThemeFromSeed(Color(teal), backgroundFor(Color(teal)), Brightness.light);
    expect(theme.colorScheme.surface, backgroundFor(Color(teal)));
  });

  testWidgets('ลากบนวงล้อแล้วได้สีใหม่ กดสีแนะนำแล้วกลับเป็นชุดสี', (tester) async {
    SharedPreferences.setMockInitialValues({});
    AppStorage.customColor.value = null;
    AppStorage.palette.value = AppPalette.peach;

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Center(child: PalettePicker()))),
    );

    final wheel = find.byType(ColorWheel);
    final center = tester.getCenter(wheel);
    // แตะขอบขวาของวง (เฉดแดง) แล้วลากลงไปขอบล่าง (เฉดเขียวเหลือง)
    final gesture = await tester.startGesture(center + const Offset(85, 0));
    await gesture.moveTo(center + const Offset(0, 85));
    await gesture.up();
    await tester.pumpAndSettle();

    final picked = AppStorage.customColor.value;
    expect(picked, isNotNull);
    expect(HSVColor.fromColor(Color(picked!)).hue, closeTo(90, 2));

    await tester.tap(find.text('มิ้นต์'));
    await tester.pumpAndSettle();
    expect(AppStorage.customColor.value, isNull);
    expect(AppStorage.palette.value, AppPalette.mint);
  });
}
