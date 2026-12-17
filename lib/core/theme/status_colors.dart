import 'package:flutter/material.dart';

/// สีบอกสถานะ (ดี / ไม่ดี / เตือน) ที่อ่านชัดทั้งโหมดสว่างและมืด
/// Colors.green / Colors.orange แบบเดิมจางเกินไปบนพื้นขาว (ต่ำกว่าเกณฑ์อ่านง่าย 4.5:1)
/// เลยใช้เฉดเข้มในโหมดสว่าง และเฉดอ่อนในโหมดมืด
extension StatusColors on BuildContext {
  bool get _isDark => Theme.of(this).brightness == Brightness.dark;

  /// ผลดี เช่น ได้เงินคืน ประหยัดได้ เหลือเก็บ
  Color get goodColor => _isDark ? Colors.green.shade300 : Colors.green.shade800;

  /// ผลไม่ดี เช่น ติดลบ
  Color get badColor => _isDark ? Colors.red.shade300 : Colors.red.shade700;

  /// คำเตือน เช่น ต้องจ่ายเพิ่ม ตัวเลขดูแปลก ยังกรอกไม่ครบ
  Color get warnColor =>
      _isDark ? Colors.orange.shade300 : const Color(0xFFB34700);
}
