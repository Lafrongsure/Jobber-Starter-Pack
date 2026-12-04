import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/config/app_info.dart';
import '../../core/i18n/app_language.dart';
import 'feedback.dart';
import 'number_field.dart';
import 'source_note.dart';

/// ห่อส่วนที่ไม่ต้องการให้ติดไปตอนคัดลอกผล (เช่น รายการสิทธิยาว ๆ)
class ExcludeFromShare extends StatelessWidget {
  final Widget child;

  const ExcludeFromShare({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

/// ห่อผลคำนวณ แล้วเพิ่มปุ่ม "คัดลอกผล" ไว้ด้านล่าง
/// ข้อความที่คัดลอกอ่านจากตัวหนังสือบนจอจริง จึงไม่ต้องเขียนสรุปแยกทุกหน้า
class ResultShare extends StatefulWidget {
  /// หัวข้อบรรทัดแรกของข้อความที่คัดลอก เช่น "เงินเดือนสุทธิ"
  final String title;
  final List<Widget> children;

  const ResultShare({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  State<ResultShare> createState() => _ResultShareState();
}

class _ResultShareState extends State<ResultShare> {
  final _contentKey = GlobalKey();

  static bool _skip(Widget w) =>
      w is ExcludeFromShare ||
      w is InfoBox ||
      w is SourceNote ||
      w is Icon ||
      w is ButtonStyleButton ||
      w is EditableText;

  static String? _textOf(Widget w) {
    if (w is Text) return w.data ?? w.textSpan?.toPlainText();
    if (w is RichText) return w.text.toPlainText();
    return null;
  }

  /// อ่านตัวหนังสือในผลลัพธ์ แถวเดียวกัน (Row) รวมเป็น "ชื่อ: ค่า"
  String _collect() {
    final lines = <String>[];

    void gather(Element e, List<String> parts) {
      final w = e.widget;
      if (_skip(w)) return;
      final t = _textOf(w);
      if (t != null) {
        if (t.trim().isNotEmpty) parts.add(t.trim());
        return;
      }
      e.visitChildren((c) => gather(c, parts));
    }

    void visit(Element e) {
      final w = e.widget;
      if (_skip(w)) return;
      if (w is Row || w is Wrap) {
        final parts = <String>[];
        gather(e, parts);
        if (parts.isNotEmpty) lines.add(parts.join(parts.length == 2 ? ': ' : ' '));
        return;
      }
      final t = _textOf(w);
      if (t != null) {
        if (t.trim().isNotEmpty) lines.add(t.trim());
        return;
      }
      e.visitChildren(visit);
    }

    final root = _contentKey.currentContext as Element?;
    root?.visitChildren(visit);
    return lines.join('\n');
  }

  String buildShareText() {
    return '${widget.title}\n'
        '${_collect()}\n\n'
        '${context.tr('คำนวณด้วย Jobber Starter Pack', 'Calculated with Jobber Starter Pack')}\n${AppInfo.webUrl}';
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: buildShareText()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr(
          'คัดลอกผลแล้ว วางในแชตหรือโน้ตได้เลย',
          'Result copied. Paste it into a chat or your notes.',
        )),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyedSubtree(
          key: _contentKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: widget.children,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: _copy,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: Text(context.tr('คัดลอกผลไปส่งต่อ', 'Copy result')),
            ),
            FeedbackButton(
              label: context.tr('ตัวเลขดูแปลก? บอกเรา', 'Numbers look off? Tell us'),
            ),
          ],
        ),
      ],
    );
  }
}
