import 'package:flutter/material.dart';

import 'field_help.dart';

/// ช่องกรอกตัวเลขหน้าตาเดียวกันทั้งแอป
class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final String? suffix;

  /// มีค่า = แสดงปุ่ม ⓘ อธิบายว่าช่องนี้คืออะไร
  final FieldHelp? help;

  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.suffix,
    this.help,
  });

  @override
  Widget build(BuildContext context) {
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
        border: const OutlineInputBorder(),
      ),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color?.withValues(alpha: 0.08) ??
            Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: const TextStyle(height: 1.5)),
    );
  }
}
