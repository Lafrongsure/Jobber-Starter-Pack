import 'package:flutter/widgets.dart';

import '../../core/storage/app_storage.dart';

/// จำค่าที่กรอกล่าสุดในเครื่องคิดเลข กลับมาเปิดใหม่ไม่ต้องกรอกซ้ำ
class InputMemory {
  InputMemory._();

  /// ใส่ค่าที่เคยกรอกกลับเข้าไปในช่อง (เรียกใน initState)
  static void restore(
    String page,
    Map<String, TextEditingController> fields,
  ) {
    final saved = AppStorage.savedInputs[page];
    if (saved == null) return;

    for (final entry in fields.entries) {
      final value = saved[entry.key];
      if (value != null) {
        entry.value.text = value;
      }
    }
  }

  /// บันทึกค่าปัจจุบัน (เรียกตอนกดคำนวณ)
  static void save(
    String page,
    Map<String, TextEditingController> fields,
  ) {
    AppStorage.saveInputs(page, {
      for (final entry in fields.entries) entry.key: entry.value.text,
    });
  }
}
