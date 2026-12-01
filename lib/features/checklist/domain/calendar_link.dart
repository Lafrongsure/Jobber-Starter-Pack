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
