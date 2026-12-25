import 'package:flutter_test/flutter_test.dart';

import 'package:firstpay/features/dashboard/domain/feature_catalog.dart';
import 'package:firstpay/features/labor/domain/labor_law_data.dart';
import 'package:firstpay/features/profile/domain/user_profile.dart';

void main() {
  test('เครื่องมือแต่ละอันอยู่ในหมวดเดียว ไม่ซ้ำกัน', () {
    final routes = [
      for (final category in featureCategories)
        for (final item in category.items) item.route,
    ];

    expect(routes.toSet().length, routes.length);
  });

  test('ค้นหาเครื่องมือได้จากชื่อและหมวด', () {
    final ot = searchFeatures('OT').map((item) => item.route);
    expect(ot, contains('/tools/ot'));

    final tax = searchFeatures('ภาษี').map((item) => item.route);
    expect(tax, containsAll(['/tax', '/tax-deduction', '/tools/freelance-tax']));

    expect(searchFeatures('   '), isEmpty);
  });

  test('ค้นหาแบบหลวม ๆ: พิมพ์ต่างไปนิด คำพ้อง ประโยคติดกัน', () {
    List<String> find(String q) => searchFeatures(q).map((item) => item.route).toList();

    // วรรณยุกต์ไม่ตรง / สะกดผิดนิดหน่อย
    expect(find('เรซูเม'), contains('/resume'));
    expect(find('เรชูเม่'), contains('/resume'));
    expect(find('คำนวน ภาษี'), contains('/tax'));
    // คำพ้องและตัวย่อ
    expect(find('cv'), contains('/resume'));
    expect(find('ตกงาน'), contains('/tools/unemployment'));
    // ตกงาน: เงินทดแทนขึ้นก่อน แล้วพ่วงเรื่องหางานใหม่ไว้ท้าย
    final jobless = find('ตกงาน');
    expect(jobless.first, '/tools/unemployment');
    expect(jobless, containsAll(['/resume', '/interview', '/links', '/government-jobs']));
    expect(find('สปส'), contains('/social-security'));
    expect(find('หาหมอ'), contains('/sso-benefits'));
    // พิมพ์เป็นประโยคติดกัน
    expect(find('ขอเงินคืนภาษี'), contains('/tax-filing'));
    expect(find('อยากรู้เรื่องลาออก'), contains('/resigning'));
    expect(find('ไล่ออกจากงาน').take(2), containsAll(['/labor', '/tools/unemployment']));
    expect(find('ไล่อออกจากงาน'), contains('/labor'));
    // ถามเป็นประโยค: เจอทั้งหน้าที่ตอบคำถามตรง ๆ และหน้าที่เกี่ยวกับเรื่องเดียวกัน
    final ssoSituation = laborSituationRoute(
      laborSituations.indexWhere((s) => s.title.startsWith('ไม่มีประกันสังคม')),
    );
    final sso = find('ทำไมไม่มีประกันสังคม');
    expect(sso.first, ssoSituation);
    expect(sso, containsAll(['/social-security', '/sso-benefits', '/tools/unemployment']));
    expect(sso.length, lessThanOrEqualTo(6));
    // งานราชการ
    expect(find('สอบ ก.พ.').first, '/government-jobs');
    expect(find('ข้าราชการได้สวัสดิการอะไร'), contains('/government-jobs'));
    // พิมพ์สั้นแบบภาษาพูด ("ประกัน" แทน "ประกันสังคม")
    final shortSso = find('ทำไมไม่มีประกันให้');
    expect(shortSso.first, ssoSituation);
    expect(shortSso, contains('/social-security'));
    // คำอังกฤษสั้น ๆ ต้องเจอเป็นคำเต็ม
    expect(find('OT').first, '/tools/ot');
    expect(find('ot'), isNot(contains('/salary-negotiation')));
    // ชื่อที่ขึ้นต้นด้วยคำค้นขึ้นก่อน
    expect(find('เงินเดือน').first, '/salary');
  });

  test('ไม่มีหมวดไหนอัดเกิน 6 อย่าง', () {
    for (final category in featureCategories) {
      expect(category.items.length, lessThanOrEqualTo(6), reason: category.title);
    }
  });

  test('แนะนำเครื่องมือตามสถานะและช่วงเวลา', () {
    final seeking = recommendedFor(
      const UserProfile(status: CareerStatus.seeking),
      DateTime(2026, 8, 1),
    ).map((item) => item.route);
    expect(seeking, contains('/resume'));
    expect(seeking, isNot(contains('/tax-filing')));

    final workingInFeb = recommendedFor(
      const UserProfile(status: CareerStatus.working),
      DateTime(2027, 2, 1),
    ).map((item) => item.route).toList();
    expect(workingInFeb.first, '/tax-filing');
    expect(workingInFeb.length, lessThanOrEqualTo(4));

    expect(recommendedFor(null, DateTime(2026, 8, 1)), isNotEmpty);
  });

  test('ค้นเรื่องในหน้ากฎหมายแรงงาน แล้วเปิดตรงเรื่องนั้นได้เลย', () {
    final results = searchFeatures('ไม่มีประกัน');
    expect(results.first.title, startsWith('ไม่มีประกันสังคม'));
    expect(results.first.route, startsWith('/labor/situation/'));
    // ทุกเรื่องมีลิงก์ไม่ซ้ำกัน
    final routes = laborSituationLinks.map((l) => l.route).toSet();
    expect(routes.length, laborSituations.length);
  });
}
