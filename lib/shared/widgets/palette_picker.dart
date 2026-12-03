import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/i18n/app_language.dart';
import '../../core/storage/app_storage.dart';
import '../../core/theme/app_palette.dart';

/// เลือกสีของแอป: วงล้อสีให้หมุนเลือกเอง + สีแนะนำ 5 สี
class PalettePicker extends StatelessWidget {
  const PalettePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([AppStorage.palette, AppStorage.customColor]),
      builder: (context, _) {
        final custom = AppStorage.customColor.value;
        final current = custom != null
            ? Color(custom)
            : Color(AppStorage.palette.value.seed);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ColorWheel(
              color: current,
              onChanged: (color) =>
                  AppStorage.customColor.value = color.toARGB32(),
              // บันทึกสีล่าสุดที่ลากไปถึง (ค่าใน notifier ใหม่กว่าค่าตอน build)
              onChangeEnd: (_) {
                final latest = AppStorage.customColor.value;
                if (latest != null) AppStorage.saveCustomColor(latest);
              },
            ),
            const SizedBox(height: 8),
            Text(
              context.tr('ลากนิ้วหมุนรอบวงเพื่อเลือกสี', 'Drag around the wheel to pick a color'),
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              context.tr('หรือเลือกสีแนะนำ', 'Or pick a suggested color'),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                for (final palette in AppPalette.values)
                  _PresetDot(
                    palette: palette,
                    selected: custom == null && AppStorage.palette.value == palette,
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _PresetDot extends StatelessWidget {
  final AppPalette palette;
  final bool selected;

  const _PresetDot({required this.palette, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: context.tr(palette.label, palette.labelEn),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => AppStorage.savePalette(palette),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(palette.seed),
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? Theme.of(context).colorScheme.onSurface
                      : Colors.transparent,
                  width: 3,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              context.tr(palette.label, palette.labelEn),
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

/// วงล้อสี: ลากหรือแตะรอบวงเพื่อเลือกเฉดสี
class ColorWheel extends StatelessWidget {
  final Color color;
  final ValueChanged<Color> onChanged;
  final ValueChanged<Color> onChangeEnd;
  final double size;

  const ColorWheel({
    super.key,
    required this.color,
    required this.onChanged,
    required this.onChangeEnd,
    this.size = 200,
  });

  static const double _ring = 30;

  Color _colorAt(Offset local) {
    final center = Offset(size / 2, size / 2);
    final delta = local - center;
    final degrees = math.atan2(delta.dy, delta.dx) * 180 / math.pi;
    return colorFromHue((degrees + 360) % 360);
  }

  @override
  Widget build(BuildContext context) {
    final hue = HSVColor.fromColor(color).hue;

    return Semantics(
      label: context.tr('วงล้อเลือกสี', 'Color wheel'),
      child: GestureDetector(
        onTapDown: (d) => onChanged(_colorAt(d.localPosition)),
        onTapUp: (d) => onChangeEnd(_colorAt(d.localPosition)),
        onPanStart: (d) => onChanged(_colorAt(d.localPosition)),
        onPanUpdate: (d) => onChanged(_colorAt(d.localPosition)),
        onPanEnd: (_) => onChangeEnd(color),
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _WheelPainter(hue: hue, color: color, ring: _ring),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                width: size - _ring * 2 - 36,
                height: size - _ring * 2 - 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(Icons.palette_outlined, color: Colors.white, size: 32),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  final double hue;
  final Color color;
  final double ring;

  _WheelPainter({required this.hue, required this.color, required this.ring});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - ring / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = ring
      ..shader = SweepGradient(
        colors: [for (var h = 0; h <= 360; h += 30) colorFromHue(h.toDouble())],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);

    // ปุ่มจับบนวง ตรงเฉดสีที่เลือก
    final angle = hue * math.pi / 180;
    final knob = center + Offset(math.cos(angle), math.sin(angle)) * radius;
    canvas.drawCircle(knob, ring / 2 + 3, Paint()..color = Colors.white);
    canvas.drawCircle(knob, ring / 2 - 2, Paint()..color = color);
    canvas.drawCircle(
      knob,
      ring / 2 + 3,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Colors.black26,
    );
  }

  @override
  bool shouldRepaint(_WheelPainter old) => old.hue != hue || old.color != color;
}
