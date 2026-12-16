import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'resume_data.dart';

/// สร้างไฟล์ PDF เรซูเม่ (ภาษาอังกฤษ)
class ResumePdf {
  static const _muted = PdfColor.fromInt(0xFF616161);

  static Future<Uint8List> build(ResumeData data) async {
    final doc = pw.Document(
      title: '${data.fullName} Resume',
      author: data.fullName,
    );

    final accent = PdfColor.fromInt(data.color.argb);
    final bytes = data.photoBytes;
    pw.ImageProvider? photo;
    if (bytes != null) {
      try {
        photo = pw.MemoryImage(bytes);
      } catch (_) {
        photo = null; // ไฟล์รูปเสีย: สร้างเรซูเม่ต่อโดยไม่มีรูป
      }
    }

    doc.addPage(
      switch (data.template) {
        ResumeTemplate.classic => _classic(data, accent, photo),
        ResumeTemplate.modern => _modern(data, accent, photo),
        ResumeTemplate.banner => _banner(data, accent, photo),
      },
    );

    return doc.save();
  }

  // ───────────── ส่วนประกอบที่ใช้ร่วมกัน ─────────────

  /// สีอ่อนลง (ผสมกับสีขาว) ใช้เป็นพื้นหลังป้ายทักษะ
  static PdfColor _tint(PdfColor color, double amount) => PdfColor(
        color.red + (1 - color.red) * amount,
        color.green + (1 - color.green) * amount,
        color.blue + (1 - color.blue) * amount,
      );

  /// รูปถ่ายวงกลม
  static pw.Widget _photo(pw.ImageProvider image, double size) {
    return pw.ClipOval(
      child: pw.Image(
        image,
        width: size,
        height: size,
        fit: pw.BoxFit.cover,
      ),
    );
  }

  static pw.Widget _sectionTitle(String title, PdfColor color) {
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

  /// แปลงข้อความติดต่อเป็นลิงก์ที่กดได้ใน PDF (อีเมล เบอร์โทร เว็บ) ไม่ใช่ลิงก์ = null
  static String? linkTarget(String text) {
    final t = text.trim();
    if (t.isEmpty) return null;
    final digits = t.replaceAll(RegExp(r'[\s\-().]'), '');
    if (RegExp(r'^\+?\d{9,15}$').hasMatch(digits)) return 'tel:$digits';
    if (t.contains(' ')) return null;
    if (RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)) return 'mailto:$t';
    if (RegExp(r'^https?://', caseSensitive: false).hasMatch(t)) return t;
    if (RegExp(r'^[\w-]+(\.[\w-]+)+(/\S*)?$').hasMatch(t)) return 'https://$t';
    return null;
  }

  static pw.Widget _linked(String text, pw.TextStyle style) {
    final target = linkTarget(text);
    final child = pw.Text(text.trim(), style: style);
    return target == null ? child : pw.UrlLink(destination: target, child: child);
  }

  /// แถวช่องทางติดต่อ คั่นด้วย | และกดได้ทีละอัน
  static pw.Widget _contactRow(
    List<String> items,
    pw.TextStyle style,
    String separator, {
    pw.WrapAlignment alignment = pw.WrapAlignment.start,
  }) {
    return pw.Wrap(
      alignment: alignment,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) pw.Text(separator, style: style),
          _linked(items[i], style),
        ],
      ],
    );
  }

  static pw.Widget _entry(ResumeEntry entry, PdfColor accent) {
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
              style: pw.TextStyle(fontSize: 10, color: accent),
            ),
          if (entry.link.trim().isNotEmpty)
            _linked(
              entry.link,
              pw.TextStyle(
                fontSize: 9,
                color: accent,
                decoration: pw.TextDecoration.underline,
              ),
            ),
          for (final bullet in entry.bullets)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2, left: 6),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('-  ', style: const pw.TextStyle(fontSize: 10)),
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
    PdfColor accent,
  ) {
    final filled = entries.where((e) => !e.isEmpty).toList();
    if (filled.isEmpty) return [];

    return [
      _sectionTitle(title, accent),
      for (final entry in filled) _entry(entry, accent),
    ];
  }

  static List<pw.Widget> _mainSections(ResumeData data, PdfColor accent) {
    return [
      if (data.summary.trim().isNotEmpty) ...[
        _sectionTitle('Summary', accent),
        pw.Text(
          data.summary.trim(),
          style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.5),
        ),
      ],
      ..._entrySection('Experience', data.experience, accent),
      ..._entrySection('Projects', data.projects, accent),
      ..._entrySection('Education', data.education, accent),
    ];
  }

  /// ทักษะเป็นป้ายสีอ่อน
  static pw.Widget _skillPills(List<String> skills, PdfColor accent) {
    return pw.Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final skill in skills)
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: pw.BoxDecoration(
              color: _tint(accent, 0.85),
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
            ),
            child: pw.Text(
              skill,
              style: pw.TextStyle(fontSize: 9, color: accent),
            ),
          ),
      ],
    );
  }

  static List<pw.Widget> _skillsAndLanguages(ResumeData data, PdfColor accent) {
    return [
      if (data.skillList.isNotEmpty) ...[
        _sectionTitle('Skills', accent),
        _skillPills(data.skillList, accent),
      ],
      if (data.languages.trim().isNotEmpty) ...[
        _sectionTitle('Languages', accent),
        pw.Text(data.languages, style: const pw.TextStyle(fontSize: 10)),
      ],
    ];
  }

  // ───────────── Template: Classic (เรียบ อ่านง่าย ระบบคัดเรซูเม่อ่านได้ดี) ─────────────

  static pw.Page _classic(
    ResumeData data,
    PdfColor accent,
    pw.ImageProvider? photo,
  ) {
    return pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      build: (context) => [
        if (photo != null)
          pw.Center(
            child: pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: _photo(photo, 72),
            ),
          ),
        pw.Center(
          child: pw.Text(
            data.fullName,
            style: pw.TextStyle(
              fontSize: 26,
              fontWeight: pw.FontWeight.bold,
              color: accent,
            ),
          ),
        ),
        if (data.headline.trim().isNotEmpty)
          pw.Center(
            child: pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4),
              child: pw.Text(
                data.headline.toUpperCase(),
                style: const pw.TextStyle(
                  fontSize: 11,
                  color: _muted,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        pw.SizedBox(height: 6),
        pw.Center(
          child: _contactRow(
            data.contactItems,
            const pw.TextStyle(fontSize: 9, color: _muted),
            '  |  ',
            alignment: pw.WrapAlignment.center,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(height: 2.5, color: accent),
        ..._mainSections(data, accent),
        ..._skillsAndLanguages(data, accent),
      ],
    );
  }

  // ───────────── Template: Banner (แถบสีด้านบน) ─────────────

  static pw.Page _banner(
    ResumeData data,
    PdfColor accent,
    pw.ImageProvider? photo,
  ) {
    const bannerHeight = 124.0;
    const marginTop = 30.0;

    return pw.MultiPage(
      pageTheme: pw.PageTheme(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(40, marginTop, 40, 36),
        buildBackground: (context) => context.pageNumber == 1
            ? pw.FullPage(
                ignoreMargins: true,
                child: pw.Column(
                  children: [
                    pw.Container(height: bannerHeight, color: accent),
                    pw.Expanded(child: pw.Container()),
                  ],
                ),
              )
            : pw.SizedBox(),
      ),
      build: (context) => [
        // ส่วนหัวอยู่บนแถบสี สูงพอดีกับแถบ
        pw.SizedBox(
          height: bannerHeight - marginTop,
          child: pw.Row(
            children: [
              if (photo != null) ...[
                _photo(photo, 74),
                pw.SizedBox(width: 16),
              ],
              pw.Expanded(
                child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(
                data.fullName,
                style: pw.TextStyle(
                  fontSize: 26,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                ),
              ),
              if (data.headline.trim().isNotEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 2),
                  child: pw.Text(
                    data.headline,
                    style: pw.TextStyle(
                      fontSize: 12,
                      color: _tint(accent, 0.75),
                    ),
                  ),
                ),
              pw.SizedBox(height: 8),
              _contactRow(
                data.contactItems,
                const pw.TextStyle(fontSize: 9, color: PdfColors.white),
                '   |   ',
              ),
            ],
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 4),
        ..._mainSections(data, accent),
        ..._skillsAndLanguages(data, accent),
      ],
    );
  }

  // ───────────── Template: Modern (แถบสีด้านซ้าย) ─────────────

  static pw.Page _modern(
    ResumeData data,
    PdfColor accent,
    pw.ImageProvider? photo,
  ) {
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
              pw.Container(width: sidebarWidth, color: accent),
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
                    if (photo != null)
                      pw.Center(
                        child: pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 4),
                          child: _photo(photo, 96),
                        ),
                      ),
                    sidebarTitle('Contact'),
                    for (final item in data.contactItems)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 4),
                        child: _linked(item, sidebarText),
                      ),
                    if (data.skillList.isNotEmpty) ...[
                      sidebarTitle('Skills'),
                      for (final skill in data.skillList)
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 3),
                          child: pw.Text('-  $skill', style: sidebarText),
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
                          style: pw.TextStyle(fontSize: 12, color: accent),
                        ),
                      ),
                    ..._mainSections(data, accent),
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
