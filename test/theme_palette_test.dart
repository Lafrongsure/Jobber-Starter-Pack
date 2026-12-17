import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/core/theme/app_palette.dart';
import 'package:firstpay/core/theme/status_colors.dart';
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

    // ตัวจานสี (GestureDetector อันแรกใน ColorWheel) ไม่ใช่แถบความสว่าง
    final disk = find
        .descendant(of: find.byType(ColorWheel), matching: find.byType(GestureDetector))
        .first;
    final center = tester.getCenter(disk);
    // แตะขอบขวาของวง (เฉดแดง) แล้วลากลงไปขอบล่าง (เฉดเขียวเหลือง)
    final gesture = await tester.startGesture(center + const Offset(85, 0));
    await gesture.moveTo(center + const Offset(0, 85));
    await gesture.up();
    await tester.pumpAndSettle();

    final picked = AppStorage.customColor.value;
    expect(picked, isNotNull);
    final hsv = HSVColor.fromColor(Color(picked!));
    expect(hsv.hue, closeTo(90, 2));
    expect(hsv.saturation, closeTo(85 / 110, 0.05));

    await tester.tap(find.text('มิ้นต์'));
    await tester.pumpAndSettle();
    expect(AppStorage.customColor.value, isNull);
    expect(AppStorage.palette.value, AppPalette.mint);
  });

  testWidgets('เลื่อนแถบความสว่างไปซ้ายสุดได้สีดำ', (tester) async {
    SharedPreferences.setMockInitialValues({});
    AppStorage.customColor.value = null;
    AppStorage.palette.value = AppPalette.peach;

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Center(child: PalettePicker()))),
    );

    final slider = find.byType(Slider);
    await tester.drag(slider, const Offset(-600, 0));
    await tester.pumpAndSettle();

    final picked = AppStorage.customColor.value;
    expect(picked, isNotNull);
    expect(HSVColor.fromColor(Color(picked!)).value, lessThan(0.02));
  });

  test('ตัวหนังสือบนแถบหัวข้อและการ์ดสีอ่อน อ่านชัดทุกชุดสี', () {
    double ratio(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
      return (hi + 0.05) / (lo + 0.05);
    }

    final seeds = [
      for (final p in AppPalette.values) Color(p.seed),
      for (var h = 0.0; h < 360; h += 30) colorFromHue(h),
    ];
    for (final seed in seeds) {
      for (final brightness in Brightness.values) {
        final s = buildAppThemeFromSeed(seed, backgroundFor(seed), brightness)
            .colorScheme;
        final pairs = {
          'primary': (s.onPrimaryContainer, s.primaryContainer),
          'secondary': (s.onSecondaryContainer, s.secondaryContainer),
          'tertiary': (s.onTertiaryContainer, s.tertiaryContainer),
        };
        pairs.forEach((name, pair) {
          expect(ratio(pair.$1, pair.$2), greaterThanOrEqualTo(4.5),
              reason: '$name container, seed $seed, $brightness');
        });
      }
    }
  });

  testWidgets('สีเขียว/แดง/ส้มบอกสถานะ อ่านชัดบนพื้นหลังทุกชุดสี', (tester) async {
    double ratio(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
      return (hi + 0.05) / (lo + 0.05);
    }

    for (final palette in AppPalette.values) {
      for (final brightness in Brightness.values) {
        late BuildContext ctx;
        await tester.pumpWidget(MaterialApp(
          theme: buildAppTheme(palette, brightness),
          home: Builder(builder: (c) {
            ctx = c;
            return const SizedBox();
          }),
        ));
        final scheme = Theme.of(ctx).colorScheme;
        for (final bg in [scheme.surface, scheme.surfaceContainerLow]) {
          for (final c in [ctx.goodColor, ctx.badColor, ctx.warnColor]) {
            expect(ratio(c, bg), greaterThanOrEqualTo(4.5),
                reason: '$c on $bg, ${palette.name} $brightness');
          }
        }
      }
    }
  });

  test('โหมดมืด: ชิปที่เลือกและการ์ดเด่น ต้องต่างจากพื้นหลังจนมองเห็น แม้สีที่เลือกจะดำ', () {
    double ratio(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
      return (hi + 0.05) / (lo + 0.05);
    }

    final seeds = [
      for (final p in AppPalette.values) Color(p.seed),
      const Color(0xFF000000),
      const Color(0xFF0A0A2A),
    ];
    for (final seed in seeds) {
      final s = buildAppThemeFromSeed(seed, backgroundFor(seed), Brightness.dark)
          .colorScheme;
      expect(ratio(s.secondaryContainer, s.surface), greaterThanOrEqualTo(1.1),
          reason: 'secondaryContainer, seed $seed');
      expect(ratio(s.primaryContainer, s.surface), greaterThanOrEqualTo(1.15),
          reason: 'primaryContainer, seed $seed');
    }
  });
}
