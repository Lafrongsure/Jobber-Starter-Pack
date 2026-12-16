import 'dart:convert';

import 'deadline_reminder.dart';

const _monthsTh = [
  'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
  'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.',
];

const _monthsEn = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// วันหมดเขตครั้งถัดไป นับจาก [now] (ถ้าปีนี้เลยไปแล้ว ใช้ปีหน้า)
DateTime nextDeadline(DeadlineReminder reminder, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final thisYear = DateTime(now.year, reminder.endMonth, reminder.endDay);

  return today.isAfter(thisYear)
      ? DateTime(now.year + 1, reminder.endMonth, reminder.endDay)
      : thisYear;
}

/// วันที่แบบอ่านง่าย เช่น "8 เม.ย. 2570" หรือ "8 Apr 2027"
String formatShortDate(DateTime date, {bool english = false}) {
  return english
      ? '${date.day} ${_monthsEn[date.month - 1]} ${date.year}'
      : '${date.day} ${_monthsTh[date.month - 1]} ${date.year + 543}';
}

String _ymd(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}'
    '${date.month.toString().padLeft(2, '0')}'
    '${date.day.toString().padLeft(2, '0')}';

/// ลิงก์เปิด Google Calendar พร้อมกรอกนัดหมายให้ (ทั้งวัน วันหมดเขต วนทุกปี)
Uri googleCalendarUri(
  DeadlineReminder reminder,
  DateTime now, {
  bool english = false,
}) {
  final deadline = nextDeadline(reminder, now);
  final title = english ? reminder.titleEn : reminder.title;
  final detail = english ? reminder.detailEn : reminder.detail;
  final start = DateTime(deadline.year, reminder.startMonth, reminder.startDay);
  final window = english
      ? 'Window: ${start.day} ${_monthsEn[start.month - 1]} – '
          '${deadline.day} ${_monthsEn[deadline.month - 1]}'
      : 'ช่วงเวลา: ${start.day} ${_monthsTh[start.month - 1]} – '
          '${deadline.day} ${_monthsTh[deadline.month - 1]}';

  return Uri.https('calendar.google.com', '/calendar/render', {
    'action': 'TEMPLATE',
    'text': english ? 'Deadline: $title' : 'หมดเขต: $title',
    'dates':
        '${_ymd(deadline)}/${_ymd(deadline.add(const Duration(days: 1)))}',
    'details': '$detail\n$window\n— Jobber Starter Pack',
    'recur': 'RRULE:FREQ=YEARLY',
  });
}

/// ข้อความในไฟล์ปฏิทิน ต้อง escape \ ; , และขึ้นบรรทัดใหม่
String _icsText(String text) => text
    .replaceAll(r'\', r'\\')
    .replaceAll(';', r'\;')
    .replaceAll(',', r'\,')
    .replaceAll('\n', r'\n');

/// มาตรฐานไฟล์ปฏิทินให้บรรทัดยาวไม่เกิน 75 ไบต์ ภาษาไทย 1 ตัวใช้ 3 ไบต์
/// จึงตัดตามไบต์ โดยไม่ตัดกลางตัวอักษร แล้วขึ้นบรรทัดต่อด้วยช่องว่าง
String _fold(String line) {
  final parts = <String>[];
  var current = StringBuffer();
  var bytes = 0;
  for (final rune in line.runes) {
    final char = String.fromCharCode(rune);
    final size = utf8.encode(char).length;
    final limit = parts.isEmpty ? 75 : 74;
    if (bytes + size > limit) {
      parts.add(current.toString());
      current = StringBuffer();
      bytes = 0;
    }
    current.write(char);
    bytes += size;
  }
  parts.add(current.toString());
  return parts.join('\r\n ');
}

String _stamp(DateTime time) {
  final t = time.toUtc();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${t.year}${two(t.month)}${two(t.day)}T${two(t.hour)}${two(t.minute)}${two(t.second)}Z';
}

/// ไฟล์ปฏิทินมาตรฐาน (.ics) เปิดได้กับปฏิทินแทบทุกแอป
/// ทุกเรื่องเป็นนัดทั้งวัน ในวันหมดเขต วนทุกปี เตือนล่วงหน้า 7 วันและ 1 วัน
String icsFor(
  List<DeadlineReminder> reminders,
  DateTime now, {
  bool english = false,
}) {
  final lines = <String>[
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Jobber Starter Pack//Deadlines//TH',
    'CALSCALE:GREGORIAN',
    'METHOD:PUBLISH',
  ];

  for (final reminder in reminders) {
    final deadline = nextDeadline(reminder, now);
    final title = english ? 'Deadline: ${reminder.titleEn}' : 'หมดเขต: ${reminder.title}';
    final detail = english ? reminder.detailEn : reminder.detail;
    lines.addAll([
      'BEGIN:VEVENT',
      'UID:${reminder.id}@jobber-starter-pack',
      'DTSTAMP:${_stamp(now)}',
      'DTSTART;VALUE=DATE:${_ymd(deadline)}',
      'DTEND;VALUE=DATE:${_ymd(deadline.add(const Duration(days: 1)))}',
      'RRULE:FREQ=YEARLY',
      'SUMMARY:${_icsText(title)}',
      'DESCRIPTION:${_icsText('$detail\n— Jobber Starter Pack')}',
      'TRANSP:TRANSPARENT',
      for (final days in [7, 1]) ...[
        'BEGIN:VALARM',
        'ACTION:DISPLAY',
        'DESCRIPTION:${_icsText(title)}',
        'TRIGGER:-P${days}D',
        'END:VALARM',
      ],
      'END:VEVENT',
    ]);
  }

  lines.add('END:VCALENDAR');
  return '${lines.map(_fold).join('\r\n')}\r\n';
}
