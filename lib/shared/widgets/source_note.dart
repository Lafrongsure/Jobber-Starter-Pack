import 'package:flutter/material.dart';
import '../../core/i18n/app_language.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/data_sources.dart';
import '../../core/config/thai_rates.dart';

/// แถบบอกปีของข้อมูลและที่มา พร้อมลิงก์ไปเว็บหน่วยงาน
class SourceNote extends StatelessWidget {
  final List<DataSource> sources;

  /// ข้อความนำ เช่น "ข้อมูลปีภาษี 2569" (ไม่ใส่ = ใช้ค่าเริ่มต้น)
  final String? label;

  const SourceNote({
    super.key,
    required this.sources,
    this.label,
  });

  Future<void> _open(BuildContext context, DataSource source) async {
    final opened = await launchUrl(
      Uri.parse(source.url),
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('เปิดลิงก์ไม่ได้: ${source.url}', 'Could not open link: ${source.url}'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 4,
        runSpacing: 0,
        children: [
          Icon(Icons.verified_outlined, size: 16, color: muted),
          Text(
            context.isEnglish
                ? '${label ?? 'Tax year ${ThaiRates.taxYearBE - 543} data'}'
                    ' · Last checked ${ThaiRates.lastReviewedEn} · Source:'
                : '${label ?? 'ข้อมูลปีภาษี ${ThaiRates.taxYearBE}'}'
                    ' · ตรวจล่าสุด ${ThaiRates.lastReviewed} · ที่มา:',
            style: TextStyle(fontSize: 12, color: muted),
          ),
          for (final source in sources)
            TextButton(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                minimumSize: const Size(0, 32),
                // ต่อจากฟอนต์ของแอป ถ้าใช้ TextStyle เปล่า ปุ่มจะเสียฟอนต์ไทยของแอป
                // แล้วเบราว์เซอร์ต้องโหลดฟอนต์สำรองมาแทน (หน้าตาไม่เหมือนส่วนอื่น)
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
              onPressed: () => _open(context, source),
              child: Text(
                context.isEnglish && source.nameEn.isNotEmpty
                    ? source.nameEn
                    : source.name,
              ),
            ),
        ],
      ),
    );
  }
}
