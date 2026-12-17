import 'package:flutter/material.dart';

/// ชุดสีให้ผู้ใช้เลือก (ค่าเริ่มต้น: พีช โทนอบอุ่น)
enum AppPalette {
  peach('พีช', 'Peach', 0xFFE07A4F, 0xFFFFF8F1),
  mint('มิ้นต์', 'Mint', 0xFF3E9C74, 0xFFF3FAF6),
  lavender('ลาเวนเดอร์', 'Lavender', 0xFF7B68C8, 0xFFF8F6FD),
  sky('ฟ้า', 'Sky', 0xFF3B8BD9, 0xFFF3F8FD),
  indigo('น้ำเงินคลาสสิก', 'Classic indigo', 0xFF3F51B5, 0xFFF7F7FC),
  grey('เทา', 'Grey', 0xFF6E6E6E, 0xFFF6F6F6),
  black('ดำ', 'Black', 0xFF1C1C1C, 0xFFF7F7F7);

  final String label;
  final String labelEn;

  /// สีหลักที่ใช้สร้างทั้งชุดสี
  final int seed;

  /// สีพื้นหลังโหมดสว่าง (อ่อนๆ อมสีหลัก)
  final int background;

  const AppPalette(this.label, this.labelEn, this.seed, this.background);

  static AppPalette fromName(String? name) => AppPalette.values.firstWhere(
        (p) => p.name == name,
        orElse: () => AppPalette.peach,
      );
}

/// สีพื้นหลังอ่อนๆ อมสีที่เลือกเอง (ใช้กับสีจากวงล้อ)
Color backgroundFor(Color seed) =>
    Color.alphaBlend(seed.withValues(alpha: 0.08), Colors.white);

/// สีจากวงล้อ: เลือกได้ทุกเฉด ความสดและความสว่างคงที่ ให้อ่านง่ายเสมอ
Color colorFromHue(double hue) =>
    HSVColor.fromAHSV(1, hue % 360, 0.62, 0.82).toColor();

/// ธีมจากชุดสีที่ตั้งไว้
ThemeData buildAppTheme(AppPalette palette, Brightness brightness) =>
    buildAppThemeFromSeed(
      Color(palette.seed),
      Color(palette.background),
      brightness,
    );

/// ธีมทั้งแอป: ฟอนต์ไทยมีหัวสำหรับเนื้อหา Mitr สำหรับหัวข้อ การ์ดมุมมน
ThemeData buildAppThemeFromSeed(
  Color seed,
  Color background,
  Brightness brightness,
) {
  final isLight = brightness == Brightness.light;

  // fidelity: สีหลักใกล้สีที่เลือกจริงๆ (ค่าเริ่มต้นของ Flutter จะลดความสดลงจนสีต่างๆ ดูคล้ายกัน)
  var scheme = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  if (isLight) {
    // พื้นการ์ด/แถบหัวข้อ: สีอ่อนของสีที่เลือก (โทนพาสเทล) ไม่ใช่สีเข้มเต็มๆ
    Color tint(Color c, double amount) =>
        Color.alphaBlend(c.withValues(alpha: amount), Colors.white);

    scheme = scheme.copyWith(
      surface: background,
      primaryContainer: tint(seed, 0.22),
      secondaryContainer: tint(seed, 0.14),
      // การ์ดเตือนใช้เฉดเดียวกับสีที่เลือก ไม่ให้เด้งเป็นสีตรงข้าม
      tertiaryContainer: tint(seed, 0.30),
      // ตัวหนังสือบนพื้นพาสเทลต้องเข้ม ถ้าใช้ค่าเดิมของ fidelity
      // สีเข้มอย่างน้ำเงินกรมท่าจะได้ตัวหนังสือสีอ่อน แทบมองไม่เห็น
      onPrimaryContainer: scheme.onSurface,
      onSecondaryContainer: scheme.onSurface,
      onTertiaryContainer: scheme.onSurface,
    );
  } else {
    // โหมดมืด: ใช้สีที่เลือกผสมบนพื้นมืด ไม่ให้การ์ดเด้งเป็นสีอื่น (เช่น เขียวน้ำทะเล)
    // สีที่เข้มมาก (เช่น ดำ) ผสมบนพื้นมืดแล้วแทบไม่ต่างจากพื้น ชิปที่เลือกกับการ์ดจะกลืนหาย
    // กรณีนี้ใช้สีหลักของโหมดมืด (ซึ่งสว่างกว่า) มาผสมแทน
    final tintSource = seed.computeLuminance() < 0.05 ? scheme.primary : seed;
    Color shade(double amount) =>
        Color.alphaBlend(tintSource.withValues(alpha: amount), scheme.surface);
    final onDark = scheme.onSurface;

    scheme = scheme.copyWith(
      primaryContainer: shade(0.30),
      onPrimaryContainer: onDark,
      secondaryContainer: shade(0.20),
      onSecondaryContainer: onDark,
      tertiaryContainer: shade(0.38),
      onTertiaryContainer: onDark,
    );
  }

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'IBMPlexSansThaiLooped',
  );

  TextStyle? heading(TextStyle? style) =>
      style?.copyWith(fontFamily: 'Mitr', fontWeight: FontWeight.w500);

  final text = base.textTheme;

  return base.copyWith(
    textTheme: text.copyWith(
      displayLarge: heading(text.displayLarge),
      displayMedium: heading(text.displayMedium),
      displaySmall: heading(text.displaySmall),
      headlineLarge: heading(text.headlineLarge),
      headlineMedium: heading(text.headlineMedium),
      headlineSmall: heading(text.headlineSmall),
      titleLarge: heading(text.titleLarge),
    ),
    // แถบหัวข้อใช้สีตามที่ผู้ใช้เลือก ให้เห็นชัดว่าเปลี่ยนสีแล้ว
    appBarTheme: AppBarTheme(
      backgroundColor: isLight ? scheme.primaryContainer : scheme.surfaceContainer,
      foregroundColor: isLight ? scheme.onPrimaryContainer : scheme.onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: heading(text.titleLarge)?.copyWith(
        color: isLight ? scheme.onPrimaryContainer : scheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: isLight ? Colors.white : scheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isLight ? Colors.white : scheme.surfaceContainer,
    ),
  );
}
