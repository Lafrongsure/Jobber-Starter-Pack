import 'package:flutter/widgets.dart';

/// ภาษาของเมนูและปุ่มในแอป (เนื้อหายาว ๆ ยังเป็นภาษาไทย)
enum AppLanguage { th, en }

/// ส่งภาษาปัจจุบันลงไปทั้งแอป เปลี่ยนภาษาแล้ววิดเจ็ตที่ใช้ context.tr จะวาดใหม่เอง
class LanguageScope extends InheritedNotifier<ValueNotifier<AppLanguage>> {
  const LanguageScope({
    super.key,
    required ValueNotifier<AppLanguage> super.notifier,
    required super.child,
  });

  static AppLanguage of(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<LanguageScope>()
            ?.notifier
            ?.value ??
        AppLanguage.th;
  }
}

extension TranslateContext on BuildContext {
  bool get isEnglish => LanguageScope.of(this) == AppLanguage.en;

  /// เลือกข้อความตามภาษาที่ตั้งไว้
  String tr(String th, String en) => isEnglish ? en : th;
}
