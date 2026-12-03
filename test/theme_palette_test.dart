import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firstpay/core/storage/app_storage.dart';
import 'package:firstpay/core/theme/app_palette.dart';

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
}
