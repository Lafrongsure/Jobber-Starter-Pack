import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_info.dart';
import '../../core/i18n/app_language.dart';

/// มีลิงก์ฟอร์มแล้วหรือยัง (ยังไม่มี = ซ่อนปุ่มส่งความคิดเห็นทั้งหมด)
bool get feedbackEnabled => AppInfo.feedbackFormUrl.isNotEmpty;

/// ลิงก์ฟอร์ม พร้อมกรอกชื่อหน้าที่ผู้ใช้อยู่ให้ล่วงหน้า (ถ้าตั้ง feedbackPageEntry ไว้)
Uri feedbackUri({String? page}) {
  final base = Uri.parse(AppInfo.feedbackFormUrl);
  if (AppInfo.feedbackPageEntry.isEmpty || page == null || page.isEmpty) {
    return base;
  }
  return base.replace(queryParameters: {
    ...base.queryParameters,
    'usp': 'pp_url',
    AppInfo.feedbackPageEntry: page,
  });
}

/// เปิดฟอร์มส่งความคิดเห็น โดยแนบชื่อหน้าปัจจุบันไปด้วย
Future<void> openFeedback(BuildContext context) async {
  final page = ModalRoute.of(context)?.settings.name;
  final opened = await launchUrl(
    feedbackUri(page: page),
    mode: LaunchMode.externalApplication,
  );
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('เปิดฟอร์มไม่ได้ ลองใหม่อีกครั้ง', 'Could not open the form. Please try again.'))),
    );
  }
}

/// ปุ่มเล็ก "ตรงนี้ผิด? บอกเรา" วางท้ายหน้า ซ่อนเองถ้ายังไม่มีฟอร์ม
class FeedbackButton extends StatelessWidget {
  final String? label;

  const FeedbackButton({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    if (!feedbackEnabled) return const SizedBox.shrink();
    return TextButton.icon(
      onPressed: () => openFeedback(context),
      icon: const Icon(Icons.flag_outlined, size: 18),
      label: Text(label ?? context.tr('เจออะไรแปลก ๆ? บอกเรา', 'Something off? Tell us')),
    );
  }
}
