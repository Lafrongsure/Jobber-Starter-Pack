import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/profile/domain/user_profile.dart';
import '../../features/resume/domain/resume_data.dart';

/// เก็บข้อมูลผู้ใช้ไว้ในเครื่อง (shared_preferences)
/// หน้าต่าง ๆ ฟังการเปลี่ยนแปลงผ่าน ValueNotifier
class AppStorage {
  static const _profileKey = 'user_profile';
  static const _checklistKey = 'checklist_done';
  static const _resumeKey = 'resume';
  static const _themeKey = 'theme_mode';
  static const _inputsKey = 'calculator_inputs';

  /// ค่าที่กรอกล่าสุดในเครื่องคิดเลขแต่ละหน้า: {หน้า: {ช่อง: ค่า}}
  static Map<String, Map<String, String>> savedInputs = {};

  /// โหมดสี: ตามระบบ / สว่าง / มืด
  static final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  /// เรซูเม่ที่บันทึกไว้ (null = ยังไม่เคยบันทึก)
  static ResumeData? resume;

  /// null = ยังไม่ได้ตั้งค่าโปรไฟล์
  static final ValueNotifier<UserProfile?> profile =
      ValueNotifier<UserProfile?>(null);

  static final ValueNotifier<Set<String>> completedTasks =
      ValueNotifier<Set<String>>(<String>{});

  /// เรียกครั้งเดียวตอนเปิดแอป
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final profileJson = prefs.getString(_profileKey);
      if (profileJson != null) {
        profile.value = UserProfile.fromJson(
          jsonDecode(profileJson) as Map<String, dynamic>,
        );
      }

      completedTasks.value =
          (prefs.getStringList(_checklistKey) ?? <String>[]).toSet();

      final themeName = prefs.getString(_themeKey);
      themeMode.value = ThemeMode.values.firstWhere(
        (mode) => mode.name == themeName,
        orElse: () => ThemeMode.system,
      );

      final inputsJson = prefs.getString(_inputsKey);
      if (inputsJson != null) {
        final decoded = jsonDecode(inputsJson) as Map<String, dynamic>;
        savedInputs = {
          for (final entry in decoded.entries)
            entry.key: Map<String, String>.from(entry.value as Map),
        };
      }

      final resumeJson = prefs.getString(_resumeKey);
      if (resumeJson != null) {
        resume = ResumeData.fromJson(
          jsonDecode(resumeJson) as Map<String, dynamic>,
        );
      }
    } catch (error) {
      // ถ้าอ่านไม่ได้ ให้เริ่มจากค่าว่าง แอปยังใช้งานได้ปกติ
      debugPrint('AppStorage load error: $error');
    }
  }

  static Future<void> saveProfile(UserProfile value) async {
    profile.value = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(value.toJson()));
  }

  static Future<void> setTaskDone(String id, bool done) async {
    final updated = Set<String>.from(completedTasks.value);

    if (done) {
      updated.add(id);
    } else {
      updated.remove(id);
    }

    completedTasks.value = updated;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, updated.toList());
  }

  static Future<void> resetChecklist() async {
    completedTasks.value = <String>{};

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_checklistKey);
  }

  static Future<void> saveResume(ResumeData value) async {
    resume = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_resumeKey, jsonEncode(value.toJson()));
  }

  static Future<void> saveThemeMode(ThemeMode mode) async {
    themeMode.value = mode;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }

  static Future<void> saveInputs(
    String page,
    Map<String, String> values,
  ) async {
    savedInputs = {...savedInputs, page: values};

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_inputsKey, jsonEncode(savedInputs));
  }
}
