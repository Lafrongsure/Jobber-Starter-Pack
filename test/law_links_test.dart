import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/core/config/data_sources.dart';
import 'package:firstpay/features/labor/domain/labor_law_data.dart';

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
}
