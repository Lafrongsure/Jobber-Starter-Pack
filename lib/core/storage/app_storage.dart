import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/profile/domain/user_profile.dart';
import '../i18n/app_language.dart';
import '../theme/app_palette.dart';
import '../../features/resume/domain/resume_data.dart';

/// เก็บข้อมูลผู้ใช้ไว้ในเครื่อง (shared_preferences)
/// หน้าต่าง ๆ ฟังการเปลี่ยนแปลงผ่าน ValueNotifier
class AppStorage {
  static const _profileKey = 'user_profile';
  static const _checklistKey = 'checklist_done';
  static const _resumeKey = 'resume';
  static const _themeKey = 'theme_mode';
  static const _inputsKey = 'calculator_inputs';
  static const _installTipKey = 'install_tip_dismissed';
  static const _languageKey = 'language';
  static const _onboardingKey = 'onboarding_done';
  static const _paletteKey = 'color_palette';
  static const _customColorKey = 'custom_color';

  /// สีที่หมุนเลือกเองจากวงล้อ (ARGB) null = ใช้ชุดสี [palette]
  static final ValueNotifier<int?> customColor = ValueNotifier<int?>(null);

  /// ชุดสีของแอปที่ผู้ใช้เลือก
  static final ValueNotifier<AppPalette> palette =
      ValueNotifier<AppPalette>(AppPalette.peach);

  /// ดูหน้าแนะนำตอนเปิดครั้งแรกแล้ว
  /// ค่าเริ่มต้นเป็น true เพื่อไม่ให้หน้าแนะนำโผล่ในเทสต์ ค่าจริงตั้งตอน [load]
  static final ValueNotifier<bool> onboardingDone = ValueNotifier<bool>(true);

  /// ภาษาของเมนูและปุ่ม
  static final ValueNotifier<AppLanguage> language =
      ValueNotifier<AppLanguage>(AppLanguage.th);

  /// ผู้ใช้กดปิดการ์ด "ติดตั้งเป็นแอป" แล้ว
  static final ValueNotifier<bool> installTipDismissed =
      ValueNotifier<bool>(false);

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

      installTipDismissed.value = prefs.getBool(_installTipKey) ?? false;

      palette.value = AppPalette.fromName(prefs.getString(_paletteKey));
      customColor.value = prefs.getInt(_customColorKey);

      // คนที่เคยกรอกโปรไฟล์แล้ว (ใช้แอปก่อนมีหน้าแนะนำ) ไม่ต้องเห็นอีก
      onboardingDone.value =
          prefs.getBool(_onboardingKey) ?? (profileJson != null);

      final languageName = prefs.getString(_languageKey);
      language.value = AppLanguage.values.firstWhere(
        (lang) => lang.name == languageName,
        orElse: () => AppLanguage.th,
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

  static Future<void> completeOnboarding() async {
    onboardingDone.value = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  /// เลือกชุดสีแนะนำ (ยกเลิกสีที่หมุนเลือกเอง)
  static Future<void> savePalette(AppPalette value) async {
    palette.value = value;
    customColor.value = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_paletteKey, value.name);
    await prefs.remove(_customColorKey);
  }

  /// บันทึกสีจากวงล้อ (ระหว่างลากให้ตั้ง [customColor].value ตรงๆ แล้วเรียกนี้ตอนปล่อยนิ้ว)
  static Future<void> saveCustomColor(int argb) async {
    customColor.value = argb;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_customColorKey, argb);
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

  static Future<void> saveLanguage(AppLanguage value) async {
    language.value = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, value.name);
  }

  static Future<void> dismissInstallTip() async {
    installTipDismissed.value = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_installTipKey, true);
  }

  // ───────────── สำรอง / ย้ายข้อมูล ─────────────

  static const String _backupApp = 'jobber-starter-pack';
  static const int _backupVersion = 1;

  /// รวมข้อมูลทั้งหมดของผู้ใช้เป็นข้อความเดียว (JSON)
  static String exportBackup() {
    return jsonEncode({
      'app': _backupApp,
      'version': _backupVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'profile': profile.value?.toJson(),
      'checklist': completedTasks.value.toList(),
      'resume': resume?.toJson(),
      'theme': themeMode.value.name,
      'palette': palette.value.name,
      'customColor': customColor.value,
      'language': language.value.name,
      'inputs': savedInputs,
    });
  }

  /// นำข้อมูลสำรองกลับมา (แทนที่ข้อมูลเดิมในเครื่องนี้)
  /// ข้อความไม่ถูกต้อง = FormatException และข้อมูลเดิมไม่ถูกแตะ
  static Future<void> importBackup(String text) async {
    final dynamic decoded;
    try {
      decoded = jsonDecode(text.trim());
    } catch (_) {
      throw const FormatException('ข้อความนี้ไม่ใช่ข้อมูลสำรองของแอป');
    }

    if (decoded is! Map || decoded['app'] != _backupApp) {
      throw const FormatException('ข้อความนี้ไม่ใช่ข้อมูลสำรองของแอป');
    }

    final data = Map<String, dynamic>.from(decoded);

    // แปลงข้อมูลให้ครบก่อน ค่อยบันทึก จะได้ไม่บันทึกครึ่ง ๆ กลาง ๆ
    final newProfile = data['profile'] is Map
        ? UserProfile.fromJson(Map<String, dynamic>.from(data['profile']))
        : null;
    final newChecklist = data['checklist'] is List
        ? (data['checklist'] as List).whereType<String>().toSet()
        : <String>{};
    final newResume = data['resume'] is Map
        ? ResumeData.fromJson(Map<String, dynamic>.from(data['resume']))
        : null;
    final newTheme = ThemeMode.values.firstWhere(
      (mode) => mode.name == data['theme'],
      orElse: () => ThemeMode.system,
    );
    final newPalette = AppPalette.fromName(
        data['palette'] is String ? data['palette'] as String : null);
    final newLanguage = AppLanguage.values.firstWhere(
      (lang) => lang.name == data['language'],
      orElse: () => AppLanguage.th,
    );
    final newInputs = <String, Map<String, String>>{};
    if (data['inputs'] is Map) {
      for (final entry in (data['inputs'] as Map).entries) {
        if (entry.value is Map) {
          newInputs[entry.key.toString()] = {
            for (final field in (entry.value as Map).entries)
              field.key.toString(): field.value.toString(),
          };
        }
      }
    }

    final prefs = await SharedPreferences.getInstance();

    if (newProfile != null) {
      await saveProfile(newProfile);
    } else {
      profile.value = null;
      await prefs.remove(_profileKey);
    }

    completedTasks.value = newChecklist;
    await prefs.setStringList(_checklistKey, newChecklist.toList());

    if (newResume != null) {
      await saveResume(newResume);
    } else {
      resume = null;
      await prefs.remove(_resumeKey);
    }

    await saveThemeMode(newTheme);
    await savePalette(newPalette);
    if (data['customColor'] is int) {
      await saveCustomColor(data['customColor'] as int);
    }
    await saveLanguage(newLanguage);

    savedInputs = newInputs;
    await prefs.setString(_inputsKey, jsonEncode(newInputs));
  }
}
