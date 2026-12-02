import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../../core/i18n/app_language.dart';
import '../domain/resume_data.dart';
import '../domain/resume_pdf.dart';

/// แสดงตัวอย่างเรซูเม่เป็นหน้า PDF ในแอป (ไม่ต้องดาวน์โหลดก่อน)
/// ด้านบนสลับแบบและสีได้ทันที
/// ถ้าใส่ [useLabel] จะมีปุ่มด้านล่าง กดแล้ว pop พร้อมข้อมูล (แบบ/สีที่เลือกอยู่)
class ResumePreviewPage extends StatefulWidget {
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
  State<ResumePreviewPage> createState() => _ResumePreviewPageState();
}

class _ResumePreviewPageState extends State<ResumePreviewPage> {
  late ResumeTemplate _template = widget.data.template;
  late ResumeColor _color = widget.data.color;

  ResumeData get _current => widget.data.withLook(_template, _color);

  @override
  Widget build(BuildContext context) {
    final current = _current;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final t in ResumeTemplate.values)
                  ChoiceChip(
                    label: Text(t.label),
                    selected: t == _template,
                    onSelected: (_) => setState(() => _template = t),
                  ),
                const SizedBox(width: 4),
                for (final c in ResumeColor.values)
                  Tooltip(
                    message: context.tr(c.label, c.labelEn),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => setState(() => _color = c),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Color(c.argb),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: c == _color
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: PdfPreview(
              // key เปลี่ยนตามแบบ/สี ให้สร้างตัวอย่างใหม่ทุกครั้งที่สลับ
              key: ValueKey('${_template.name}-${_color.name}'),
              build: (_) => ResumePdf.build(current),
              pdfFileName: widget.fileName,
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
          ),
        ],
      ),
      bottomNavigationBar: widget.useLabel == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(context, current),
                  icon: const Icon(Icons.edit_note),
                  label: Text(widget.useLabel!),
                ),
              ),
            ),
    );
  }
}
