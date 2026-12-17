import 'package:flutter/material.dart';

import '../utils/input_checks.dart';
import 'field_help.dart';
import '../../core/theme/status_colors.dart';

/// ช่องกรอกตัวเลขหน้าตาเดียวกันทั้งแอป
class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final String? suffix;

  /// มีค่า = แสดงปุ่ม ⓘ อธิบายว่าช่องนี้คืออะไร
  final FieldHelp? help;

  /// ตรวจค่าที่กรอก: ผิดปกติแค่ขึ้นข้อความเตือนสีส้มใต้ช่อง ไม่บล็อกการคำนวณ
  final InputCheck? check;

  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.suffix,
    this.help,
    this.check,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final text = value.text.replaceAll(',', '').trim();
        final number = double.tryParse(text);
        final warning =
            (check == null || number == null) ? null : check!(number);
        final warnColor = context.warnColor;

        return TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            prefixIcon: icon == null ? null : Icon(icon),
            suffixText: suffix,
            suffixIcon: help == null ? null : FieldHelpButton(help!),
            helper: warning == null
                ? null
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded, size: 16, color: warnColor),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          warning,
                          style: TextStyle(fontSize: 12.5, color: warnColor, height: 1.4),
                        ),
                      ),
                    ],
                  ),
            enabledBorder: warning == null
                ? null
                : OutlineInputBorder(borderSide: BorderSide(color: warnColor)),
            border: const OutlineInputBorder(),
          ),
        );
      },
    );
  }
}

/// แถว "ชื่อ ....... ค่า"
class ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final Color? color;

  const ResultRow(
    this.label,
    this.value, {
    super.key,
    this.bold = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: bold ? 17 : 15,
      color: color,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

/// กล่องข้อความหมายเหตุ/เคล็ดลับ
class InfoBox extends StatelessWidget {
  final String text;
  /// สีพื้น (ไม่ใส่ = สีอ่อนของธีมที่ผู้ใช้เลือก)
  final Color? color;

  const InfoBox(
    this.text, {
    super.key,
    this.color,
  });

  /// อีโมจินำหน้าข้อความ แปลงเป็นไอคอนสีตามธีมแทน
  static const _leadIcons = {
    '💡': Icons.lightbulb_outline,
    '⚠️': Icons.warning_amber_rounded,
    '⚠': Icons.warning_amber_rounded,
    '✅': Icons.check_circle_outline,
  };

  @override
  Widget build(BuildContext context) {
    IconData? icon;
    var body = text;
    for (final entry in _leadIcons.entries) {
      if (body.startsWith(entry.key)) {
        icon = entry.value;
        body = body.substring(entry.key.length).trimLeft();
        break;
      }
    }
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color?.withValues(alpha: 0.08) ??
            scheme.secondaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: icon == null
          ? Text(body, style: const TextStyle(height: 1.5))
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(icon, size: 20, color: color ?? scheme.primary),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(body, style: const TextStyle(height: 1.5))),
              ],
            ),
    );
  }
}
