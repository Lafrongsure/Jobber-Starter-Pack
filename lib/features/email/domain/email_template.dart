/// หมวดของ template อีเมล
enum EmailCategory {
  leave('การลา / WFH', 'Leave & WFH'),
  work('ระหว่างทำงาน', 'At work'),
  job('หางาน', 'Job hunting'),
  career('เงินเดือน เอกสาร ลาออก', 'Pay, documents, leaving');

  final String label;
  final String labelEn;

  const EmailCategory(this.label, this.labelEn);
}

/// เนื้อหาอีเมล 1 ภาษา
/// ช่องที่ต้องกรอกเขียนในวงเล็บเหลี่ยม เช่น [ชื่อหัวหน้า]
class EmailContent {
  final String subject;
  final String body;

  const EmailContent({
    required this.subject,
    required this.body,
  });

  static final RegExp placeholderPattern =
      RegExp(r'\[([^\]]+)\]');

  /// รายชื่อช่องที่ต้องกรอก (ไม่ซ้ำ เรียงตามลำดับที่เจอ)
  List<String> get placeholders {
    final found = <String>[];

    for (final match in placeholderPattern
        .allMatches('$subject\n$body')) {
      final name = match.group(1)!;

      if (!found.contains(name)) {
        found.add(name);
      }
    }

    return found;
  }

  /// แทนค่าช่องที่กรอกแล้ว ช่องที่ยังว่างจะคงไว้เป็น [ชื่อช่อง]
  EmailContent fill(Map<String, String> values) {
    String replace(String text) {
      return text.replaceAllMapped(
        placeholderPattern,
        (match) {
          final value = values[match.group(1)]?.trim() ?? '';

          return value.isEmpty ? match.group(0)! : value;
        },
      );
    }

    return EmailContent(
      subject: replace(subject),
      body: replace(body),
    );
  }
}

class EmailTemplate {
  final String title;
  final String description;
  final EmailCategory category;
  final EmailContent thai;
  final EmailContent english;
  final List<String> tips;

  const EmailTemplate({
    required this.title,
    required this.description,
    required this.category,
    required this.thai,
    required this.english,
    this.tips = const [],
  });
}
