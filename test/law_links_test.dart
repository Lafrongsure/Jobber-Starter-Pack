import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/core/config/data_sources.dart';
import 'package:firstpay/features/labor/domain/labor_law_data.dart';
import 'package:firstpay/features/labor/domain/law_texts.dart';
import 'package:firstpay/features/labor/presentation/law_link.dart';

void main() {
  test('มาตราแต่ละข้อลิงก์ไปกฎหมายที่ถูกฉบับ', () {
    expect(actFor('มาตรา 118'), DataSources.laborProtectionAct);
    expect(actFor('พ.ร.บ.ประกันสังคม มาตรา 34'), DataSources.socialSecurityAct);
    expect(actFor('ประกันสังคม (ว่างงาน)'), DataSources.socialSecurityAct);
    expect(actFor('ป.พ.พ. มาตรา 585'), isNull);
  });

  test('ทุกมาตราที่อ้างในหน้ากฎหมายแรงงานมีลิงก์ตัวบท (ยกเว้นที่ไม่ใช่ พ.ร.บ. สองฉบับนี้)', () {
    const noLinkOk = {'ป.พ.พ. มาตรา 585', 'สัญญาจ้าง'};
    final sections = [
      for (final s in laborSituations) ...s.laws.map((l) => l.section),
      for (final r in basicRights) r.section,
    ];
    for (final section in sections) {
      if (noLinkOk.contains(section)) continue;
      expect(actFor(section), isNotNull, reason: section);
    }
    for (final source in [DataSources.laborProtectionAct, DataSources.socialSecurityAct]) {
      expect(Uri.parse(source.url).scheme, 'https');
      expect(Uri.parse(source.url).host, endsWith('.go.th'));
    }
  });

  test('อ่านเลขมาตราจากป้ายได้ถูก', () {
    expect(sectionNumbers('มาตรา 23, 27'), ['23', '27']);
    expect(sectionNumbers('มาตรา 32 และ 57'), ['32', '57']);
    expect(sectionNumbers('มาตรา 76 (ต่อ)'), ['76']);
    expect(sectionNumbers('พ.ร.บ.ประกันสังคม มาตรา 4 (1)'), ['4']);
    expect(sectionNumbers('พ.ร.บ.ประกันสังคม มาตรา 39 / 40 (ไม่ได้เป็นลูกจ้าง)'), ['39', '40']);
    expect(sectionNumbers('ประกันสังคม (ว่างงาน)'), isEmpty);
  });

  test('ทุกมาตราที่แอปอ้างถึง มีตัวบทจริงให้อ่าน และหน้าในไฟล์ถูกช่วง', () {
    final labels = [
      for (final s in laborSituations) ...s.laws.map((l) => l.section),
      for (final r in basicRights) r.section,
    ];
    for (final label in labels) {
      for (final number in sectionNumbers(label)) {
        if (actFor(label) == null) continue;
        final found = lawTextsFor(label).map((e) => e.$1);
        expect(found, contains(number), reason: label);
      }
    }
    for (final law in laborProtectionActText.values) {
      expect(law.text.length, greaterThan(40));
      expect(law.page, inInclusiveRange(1, 43));
    }
    for (final law in socialSecurityActText.values) {
      expect(law.page, inInclusiveRange(1, 42));
    }
    // ตัวบทมาตรา 118 ต้องมีค่าชดเชยครบทั้ง 6 ขั้น (ถึง 400 วัน)
    expect(laborProtectionActText['118']!.text, contains('สี่ร้อยวัน'));
    expect(lawPageUrl(DataSources.laborProtectionAct, 27), endsWith('.pdf#page=27'));
  });

  testWidgets('กด "อ่านตัวบท" แล้วเห็นตัวบทจริงของมาตรานั้น', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: LawSectionLabel('มาตรา 30'))),
    ));
    await tester.tap(find.text('อ่านตัวบท'));
    await tester.pumpAndSettle();
    expect(find.textContaining('หยุดพักผ่อนประจำปี', findRichText: true), findsWidgets);
    expect(find.text('เปิดไฟล์ทางการ หน้า 9'), findsOneWidget);
  });
}
