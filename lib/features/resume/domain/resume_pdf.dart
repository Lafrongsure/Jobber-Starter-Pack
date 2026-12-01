import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'resume_data.dart';

/// สร้างไฟล์ PDF เรซูเม่ (ภาษาอังกฤษ)
class ResumePdf {
  static const _accent = PdfColor.fromInt(0xFF3F51B5);
  static const _muted = PdfColor.fromInt(0xFF616161);

  static Future<Uint8List> build(ResumeData data) async {
    final doc = pw.Document(
      title: '${data.fullName} Resume',
      author: data.fullName,
    );

    doc.addPage(
      data.template == ResumeTemplate.modern
          ? _modern(data)
          : _classic(data),
    );

    return doc.save();
  }

  // ───────────── ส่วนประกอบที่ใช้ร่วมกัน ─────────────

  static pw.Widget _sectionTitle(String title, {PdfColor color = _accent}) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 14, bottom: 6),
      padding: const pw.EdgeInsets.only(bottom: 3),
      decoration: pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: color, width: 1),
        ),
      ),
      child: pw.Text(
        title.toUpperCase(),
        style: pw.TextStyle(
          fontSize: 11,
          fontWeight: pw.FontWeight.bold,
          color: color,
          letterSpacing: 1,
        ),
      ),
    );
  }

  static pw.Widget _entry(ResumeEntry entry) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  entry.title,
                  style: pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (entry.period.trim().isNotEmpty)
                pw.Text(
                  entry.period,
                  style: const pw.TextStyle(fontSize: 9, color: _muted),
                ),
            ],
          ),
          if (entry.organization.trim().isNotEmpty)
            pw.Text(
              entry.organization,
              style: const pw.TextStyle(fontSize: 10, color: _muted),
            ),
          for (final bullet in entry.bullets)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2, left: 6),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('•  ', style: const pw.TextStyle(fontSize: 10)),
                  pw.Expanded(
                    child: pw.Text(
                      bullet,
                      style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  static List<pw.Widget> _entrySection(
    String title,
    List<ResumeEntry> entries,
  ) {
    final filled = entries.where((e) => !e.isEmpty).toList();
    if (filled.isEmpty) return [];

    return [
      _sectionTitle(title),
      for (final entry in filled) _entry(entry),
    ];
  }

  static List<pw.Widget> _mainSections(ResumeData data) {
    return [
      if (data.summary.trim().isNotEmpty) ...[
        _sectionTitle('Summary'),
        pw.Text(
          data.summary.trim(),
          style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.5),
        ),
      ],
      ..._entrySection('Experience', data.experience),
      ..._entrySection('Projects', data.projects),
      ..._entrySection('Education', data.education),
    ];
  }

  // ───────────── Template: Classic ─────────────

  static pw.Page _classic(ResumeData data) {
    return pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      build: (context) => [
        pw.Center(
          child: pw.Text(
            data.fullName,
            style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
          ),
        ),
        if (data.headline.trim().isNotEmpty)
          pw.Center(
            child: pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4),
              child: pw.Text(
                data.headline,
                style: const pw.TextStyle(fontSize: 12, color: _accent),
              ),
            ),
          ),
        pw.SizedBox(height: 6),
        pw.Center(
          child: pw.Text(
            data.contactItems.join('  |  '),
            textAlign: pw.TextAlign.center,
            style: const pw.TextStyle(fontSize: 9, color: _muted),
          ),
        ),
        ..._mainSections(data),
        if (data.skillList.isNotEmpty) ...[
          _sectionTitle('Skills'),
          pw.Text(
            data.skillList.join('  •  '),
            style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.5),
          ),
        ],
        if (data.languages.trim().isNotEmpty) ...[
          _sectionTitle('Languages'),
          pw.Text(data.languages, style: const pw.TextStyle(fontSize: 10)),
        ],
      ],
    );
  }

  // ───────────── Template: Modern (แถบสีด้านซ้าย) ─────────────

  static pw.Page _modern(ResumeData data) {
    const sidebarWidth = 170.0;

    pw.Widget sidebarTitle(String title) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 16, bottom: 6),
          child: pw.Text(
            title.toUpperCase(),
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
              letterSpacing: 1,
            ),
          ),
        );

    const sidebarText = pw.TextStyle(fontSize: 9, color: PdfColors.white);

    return pw.MultiPage(
      pageTheme: pw.PageTheme(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        buildBackground: (context) => pw.FullPage(
          ignoreMargins: true,
          child: pw.Row(
            children: [
              pw.Container(width: sidebarWidth, color: _accent),
              pw.Expanded(child: pw.Container()),
            ],
          ),
        ),
      ),
      build: (context) => [
        pw.Partitions(
          children: [
            pw.Partition(
              width: sidebarWidth,
              child: pw.Padding(
                padding: const pw.EdgeInsets.fromLTRB(18, 32, 14, 18),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    sidebarTitle('Contact'),
                    for (final item in data.contactItems)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 4),
                        child: pw.Text(item, style: sidebarText),
                      ),
                    if (data.skillList.isNotEmpty) ...[
                      sidebarTitle('Skills'),
                      for (final skill in data.skillList)
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 3),
                          child: pw.Text('•  $skill', style: sidebarText),
                        ),
                    ],
                    if (data.languages.trim().isNotEmpty) ...[
                      sidebarTitle('Languages'),
                      pw.Text(data.languages, style: sidebarText),
                    ],
                  ],
                ),
              ),
            ),
            pw.Partition(
              child: pw.Padding(
                padding: const pw.EdgeInsets.fromLTRB(24, 32, 32, 24),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      data.fullName,
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    if (data.headline.trim().isNotEmpty)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 4),
                        child: pw.Text(
                          data.headline,
                          style: const pw.TextStyle(
                            fontSize: 12,
                            color: _accent,
                          ),
                        ),
                      ),
                    ..._mainSections(data),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
