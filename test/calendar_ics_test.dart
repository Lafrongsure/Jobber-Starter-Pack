import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/checklist/domain/calendar_link.dart';
import 'package:firstpay/features/checklist/domain/deadline_reminder.dart';

void main() {
  final now = DateTime(2026, 12, 16);

  test('ไฟล์ .ics มีทุกเรื่อง เป็นนัดทั้งวัน วนทุกปี และเตือนล่วงหน้า', () {
    final ics = icsFor(deadlineReminders, now);

    expect(ics, startsWith('BEGIN:VCALENDAR\r\n'));
    expect(ics.trimRight(), endsWith('END:VCALENDAR'));
    expect('BEGIN:VEVENT'.allMatches(ics).length, deadlineReminders.length);
    expect('RRULE:FREQ=YEARLY'.allMatches(ics).length, deadlineReminders.length);
    expect(ics, contains('DTSTART;VALUE=DATE:'));
    expect(ics, contains('TRIGGER:-P7D'));
    expect(ics, contains('TRIGGER:-P1D'));
  });

  test('บรรทัดในไฟล์ยาวไม่เกิน 75 ไบต์ แม้เป็นภาษาไทย และ escape เครื่องหมายครบ', () {
    final ics = icsFor(deadlineReminders, now);
    for (final line in ics.split('\r\n')) {
      expect(utf8.encode(line).length, lessThanOrEqualTo(75), reason: line);
    }

    // ต่อบรรทัดที่ถูกตัดกลับมาแล้ว ข้อความภาษาไทยต้องอ่านได้ครบ
    final unfolded = ics.replaceAll('\r\n ', '');
    final first = deadlineReminders.first;
    expect(unfolded, contains('SUMMARY:หมดเขต: ${first.title.replaceAll(',', r'\,')}'));
  });

  test('ไฟล์ภาษาอังกฤษใช้ชื่อภาษาอังกฤษ', () {
    final ics = icsFor([deadlineReminders.first], now, english: true);
    expect(ics.replaceAll('\r\n ', ''), contains('Deadline: '));
  });
}
