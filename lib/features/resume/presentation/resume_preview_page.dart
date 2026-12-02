import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../../core/i18n/app_language.dart';
import '../domain/resume_data.dart';
import '../domain/resume_pdf.dart';

/// แสดงตัวอย่างเรซูเม่เป็นหน้า PDF ในแอปเลย (ไม่ต้องดาวน์โหลดก่อน)
/// ถ้าใส่ [useLabel] จะมีปุ่มด้านล่าง กดแล้ว pop(true)
class ResumePreviewPage extends StatelessWidget {
  final ResumeData data;
  final String title;
  final String fileName;
  final String? useLabel;

  const ResumePreviewPage({
    super.key,
    required this.data,
    required this.title,
    required this.fileName,
    this.useLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: PdfPreview(
        build: (_) => ResumePdf.build(data),
        pdfFileName: fileName,
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        loadingWidget: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(context.tr('กำลังสร้างตัวอย่าง…', 'Building preview…')),
          ],
        ),
      ),
      bottomNavigationBar: useLabel == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(context, true),
                  icon: const Icon(Icons.edit_note),
                  label: Text(useLabel!),
                ),
              ),
            ),
    );
  }
}
