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
              context.tr('แตะหรือลากบนจานสี กลางวงคือสีขาว เลื่อนแถบไปซ้ายจนสุดได้สีดำ', 'Tap or drag on the wheel. The center is white; slide left for black.'),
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

/// จานสีเต็มวง: มุม = เฉดสี, ระยะจากกลาง = ความสด (กลางวงคือสีขาว)
/// แถบเลื่อนด้านล่าง = ความสว่าง (ซ้ายสุดคือสีดำ) เลือกได้ครบทุกสีรวมขาว เทา ดำ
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
    this.size = 220,
  });

  HSVColor get _hsv => HSVColor.fromColor(color);

  Color _colorAt(Offset local) {
    final radius = size / 2;
    final delta = local - Offset(radius, radius);
    final degrees = math.atan2(delta.dy, delta.dx) * 180 / math.pi;
    final saturation = (delta.distance / radius).clamp(0.0, 1.0);
    // ถ้าเดิมมืดสนิท ยกความสว่างขึ้นให้เห็นสีที่ลากไปเลือก
    final value = _hsv.value < 0.2 ? 0.85 : _hsv.value;
    return HSVColor.fromAHSV(1, (degrees + 360) % 360, saturation, value).toColor();
  }

  @override
  Widget build(BuildContext context) {
    final hsv = _hsv;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          label: context.tr('จานสี', 'Color wheel'),
          child: GestureDetector(
            onTapDown: (d) => onChanged(_colorAt(d.localPosition)),
            onTapUp: (d) => onChangeEnd(_colorAt(d.localPosition)),
            onPanStart: (d) => onChanged(_colorAt(d.localPosition)),
            onPanUpdate: (d) => onChanged(_colorAt(d.localPosition)),
            onPanEnd: (_) => onChangeEnd(color),
            child: SizedBox(
              width: size,
              height: size,
              child: CustomPaint(painter: _WheelPainter(hsv: hsv)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: size + 40,
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                ),
              ),
              Expanded(
                child: Slider(
                  value: hsv.value,
                  label: context.tr('ความสว่าง', 'Brightness'),
                  semanticFormatterCallback: (v) =>
                      '${context.tr('ความสว่าง', 'Brightness')} ${(v * 100).round()}%',
                  onChanged: (v) => onChanged(hsv.withValue(v).toColor()),
                  onChangeEnd: (v) => onChangeEnd(hsv.withValue(v).toColor()),
                ),
              ),
              const Icon(Icons.light_mode_outlined, size: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class _WheelPainter extends CustomPainter {
  final HSVColor hsv;

  _WheelPainter({required this.hsv});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // เฉดสีรอบวง
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = SweepGradient(
          colors: [
            for (var h = 0; h <= 360; h += 30)
              HSVColor.fromAHSV(1, h.toDouble(), 1, 1).toColor(),
          ],
        ).createShader(rect),
    );
    // กลางวงเป็นสีขาว ค่อยๆ จางออกไปที่ขอบ
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [Colors.white, Colors.white.withValues(alpha: 0)],
        ).createShader(rect),
    );
    // ความสว่าง: ยิ่งต่ำยิ่งมืด
    if (hsv.value < 1) {
      canvas.drawCircle(
        center,
        radius,
        Paint()..color = Colors.black.withValues(alpha: 1 - hsv.value),
      );
    }
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black12,
    );

    // จุดที่เลือก
    final angle = hsv.hue * math.pi / 180;
    final knob = center +
        Offset(math.cos(angle), math.sin(angle)) * (hsv.saturation * radius);
    final color = hsv.toColor();
    canvas.drawCircle(knob, 15, Paint()..color = Colors.white);
    canvas.drawCircle(knob, 11, Paint()..color = color);
    canvas.drawCircle(
      knob,
      15,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Colors.black38,
    );
  }

  @override
  bool shouldRepaint(_WheelPainter old) => old.hsv != hsv;
}
