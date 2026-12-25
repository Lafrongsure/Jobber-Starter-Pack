import 'package:flutter/material.dart';

import '../../labor/domain/labor_law_data.dart';
import '../../profile/domain/user_profile.dart';

/// 1 เครื่องมือในแอป
class FeatureLink {
  final String emoji;
  final String title;
  final String subtitle;
  final String route;

  /// ชื่อและคำอธิบายภาษาอังกฤษ
  final String titleEn;
  final String subtitleEn;

  const FeatureLink(
    this.emoji,
    this.title,
    this.subtitle,
    this.route, {
    required this.titleEn,
    required this.subtitleEn,
  });
}

/// หมวดบนหน้าหลัก รวมเครื่องมือที่เกี่ยวข้องกันไว้ด้วยกัน
class FeatureCategory {
  final String title;
  final String subtitle;
  final String titleEn;
  final String subtitleEn;
  final IconData icon;
  final Color color;

  final List<FeatureLink> items;

  const FeatureCategory({
    required this.title,
    required this.subtitle,
    required this.titleEn,
    required this.subtitleEn,
    required this.icon,
    required this.color,
    required this.items,
  });
}

const List<FeatureCategory> featureCategories = [
  FeatureCategory(
    title: 'หางาน',
    subtitle: 'เรซูเม่ สัมภาษณ์ ต่อรองเงินเดือน',
    titleEn: 'Job hunting',
    subtitleEn: 'Resume, interviews, offers',
    icon: Icons.work_outline,
    color: Colors.deepOrange,
    items: [
      FeatureLink('📝', 'สร้างเรซูเม่', 'กรอกแล้วออกเป็น PDF', '/resume',
          titleEn: 'Resume builder', subtitleEn: 'Fill in and export as PDF'),
      FeatureLink('🎤', 'คำถามสัมภาษณ์', 'คลังคำถามแต่ละสายงาน พร้อมเคล็ดลับการตอบ', '/interview',
          titleEn: 'Interview questions', subtitleEn: 'Common questions by field, with tips'),
      FeatureLink('🤝', 'ต่อรองเงินเดือน', 'เตรียมตัวก่อนคุยเรื่องเงิน', '/salary-negotiation',
          titleEn: 'Salary negotiation', subtitleEn: 'Prepare before talking money'),
      FeatureLink('⚖️', 'เทียบข้อเสนองาน', 'บริษัทไหนได้เงินจริงมากกว่า', '/tools/offers',
          titleEn: 'Compare job offers', subtitleEn: 'Which company really pays more'),
      FeatureLink('🚨', 'รู้ทันมิจฉาชีพ', 'งานหลอก บัญชีม้า โดนหลอกต้องทำไง', '/scams',
          titleEn: 'Avoiding scams', subtitleEn: 'Fake jobs, mule accounts, what to do'),
      FeatureLink('🏛', 'ทำงานราชการ', 'สอบ ก.พ. สวัสดิการ กบข. ต่างจากเอกชนยังไง', '/government-jobs',
          titleEn: 'Government jobs', subtitleEn: 'Civil service exam, benefits, pension'),
    ],
  ),
  FeatureCategory(
    title: 'เริ่มงานใหม่',
    subtitle: 'ทดลองงาน สลิป อีเมล เช่าห้อง',
    titleEn: 'Starting a job',
    subtitleEn: 'Probation, payslip, emails, renting',
    icon: Icons.badge_outlined,
    color: Colors.blue,
    items: [
      FeatureLink('💼', 'ช่วงทดลองงาน', 'สิทธิช่วงโปร 119 วัน ทำยังไงให้ผ่าน', '/probation',
          titleEn: 'Probation period', subtitleEn: 'Your rights, the 119-day rule, passing'),
      FeatureLink('📄', 'อ่านสลิปเงินเดือน', 'เข้าใจทุกบรรทัดในสลิป', '/payslip',
          titleEn: 'Read your payslip', subtitleEn: 'Understand every line'),
      FeatureLink('✉️', 'อีเมลงาน', '18 แบบ ไทย-อังกฤษ กรอกแล้วเปิดในแอปอีเมลได้เลย', '/email-templates',
          titleEn: 'Work emails', subtitleEn: '18 Thai and English templates, ready to send'),
      FeatureLink('🇬🇧', 'ภาษาอังกฤษในที่ทำงาน', 'ประโยคพูดตอนประชุม โทร แชตกับทีม', '/english',
          titleEn: 'English at work', subtitleEn: 'Phrases for meetings, calls and team chat'),
      FeatureLink('📖', 'ศัพท์ที่ทำงาน', 'KPI, Probation, 50 ทวิ, PVD ฯลฯ', '/glossary',
          titleEn: 'Workplace glossary', subtitleEn: 'KPI, Probation, 50 Tawi, PVD…'),
      FeatureLink('🏠', 'เช่าห้องครั้งแรก', 'สิทธิผู้เช่า ค่าน้ำไฟ เงินประกัน', '/renting',
          titleEn: 'First-time renting', subtitleEn: 'Tenant rights, utilities, deposit'),
    ],
  ),
  FeatureCategory(
    title: 'เงินเดือนและเงินออม',
    subtitle: 'เงินสุทธิ แบ่งเงิน ลงทุน กยศ.',
    titleEn: 'Salary & savings',
    subtitleEn: 'Net pay, budgeting, investing, loans',
    icon: Icons.payments_outlined,
    color: Colors.teal,
    items: [
      FeatureLink('💰', 'เงินเดือนสุทธิ', 'หักภาษีและประกันสังคมแล้วเหลือเท่าไร', '/salary',
          titleEn: 'Net salary', subtitleEn: 'Take-home pay after tax & social security'),
      FeatureLink('📊', 'วางแผนแบ่งเงิน', 'จำเป็น ออม ลงทุน ใช้เล่น', '/financial-planning',
          titleEn: 'Budget your salary', subtitleEn: 'Needs, savings, investing, fun'),
      FeatureLink('🏙️', 'ค่าครองชีพในเมือง', 'เงินเดือนนี้พออยู่กรุงเทพฯ ไหม', '/tools/living',
          titleEn: 'Cost of living', subtitleEn: 'Can your salary cover city life?'),
      FeatureLink('📈', 'เริ่มต้นลงทุน', 'พื้นฐานสำหรับมือใหม่', '/investment',
          titleEn: 'Start investing', subtitleEn: 'Basics for beginners'),
      FeatureLink('💳', 'เครดิตและหนี้', 'จัดการหนี้ สร้างเครดิตที่ดี', '/debt',
          titleEn: 'Credit & debt', subtitleEn: 'Manage debt, build good credit'),
      FeatureLink('🎓', 'กยศ. หลังเรียนจบ', 'ปลอดหนี้ งวดแรก หักผ่านนายจ้าง', '/student-loan',
          titleEn: 'Student loan (กยศ.)', subtitleEn: 'Grace period, first payment, payroll deduction'),
    ],
  ),
  FeatureCategory(
    title: 'ภาษี',
    subtitle: 'คำนวณ ลดหย่อน ยื่นภาษี',
    titleEn: 'Tax',
    subtitleEn: 'Calculate, deductions, filing',
    icon: Icons.receipt_long,
    color: Colors.indigo,
    items: [
      FeatureLink('🧾', 'คำนวณภาษี', 'ภาษีเงินเดือนทั้งปี', '/tax',
          titleEn: 'Income tax', subtitleEn: 'Your yearly tax on salary'),
      FeatureLink('🧮', 'วางแผนลดหย่อน', 'ลดหย่อนแล้วประหยัดเท่าไร', '/tax-deduction',
          titleEn: 'Tax deductions', subtitleEn: 'How much you save with deductions'),
      FeatureLink('📤', 'ยื่นภาษีออนไลน์', 'ทีละขั้น ภ.ง.ด.91 กรอก 50 ทวิ ขอคืนภาษี', '/tax-filing',
          titleEn: 'File tax online', subtitleEn: 'Step by step: PND 91, 50 Tawi, refunds'),
      FeatureLink('🧑‍💻', 'ภาษีฟรีแลนซ์', 'โดนหัก 3% แล้วได้คืนหรือจ่ายเพิ่ม', '/tools/freelance-tax',
          titleEn: 'Freelance tax', subtitleEn: '3% withheld: refund or pay more?'),
    ],
  ),
  FeatureCategory(
    title: 'ประกันสังคม',
    subtitle: 'เงินสมทบ สิทธิรักษา ว่างงาน',
    titleEn: 'Social security',
    subtitleEn: 'Contributions, benefits, unemployment',
    icon: Icons.health_and_safety_outlined,
    color: Colors.green,
    items: [
      FeatureLink('🏥', 'ประกันสังคม', 'เงินสมทบและสิทธิที่ได้', '/social-security',
          titleEn: 'Social security', subtitleEn: 'Contributions and benefits'),
      FeatureLink('🦷', 'สิทธิประกันสังคมที่ใช้ได้', 'ทำฟัน ตรวจสุขภาพ เปลี่ยนโรงพยาบาล', '/sso-benefits',
          titleEn: 'Using your SSO benefits', subtitleEn: 'Dental, health checks, changing hospital'),
      FeatureLink('🧾', 'เงินทดแทนว่างงาน', 'ลาออก/ถูกเลิกจ้าง ได้เงินประกันสังคมเท่าไร', '/tools/unemployment',
          titleEn: 'Unemployment benefit', subtitleEn: 'What social security pays if you leave'),
    ],
  ),
  FeatureCategory(
    title: 'สิทธิและกฎหมาย',
    subtitle: 'กฎหมายแรงงาน OT ลาออก เบอร์ช่วยเหลือ',
    titleEn: 'Rights & law',
    subtitleEn: 'Labor law, OT, resigning, helplines',
    icon: Icons.gavel,
    color: Colors.red,
    items: [
      FeatureLink('⚖️', 'กฎหมายแรงงาน', 'เจอปัญหาแบบไหน ทำอะไรได้บ้าง', '/labor',
          titleEn: 'Labor law', subtitleEn: 'Your rights and what to do'),
      FeatureLink('⏰', 'คำนวณค่า OT', 'OT วันทำงาน วันหยุด ได้กี่บาท', '/tools/ot',
          titleEn: 'OT calculator', subtitleEn: 'Overtime and holiday pay'),
      FeatureLink('🚪', 'ลาออกและเปลี่ยนงาน', 'แจ้งล่วงหน้า PVD ประกันสังคม', '/resigning',
          titleEn: 'Resigning', subtitleEn: 'Notice, provident fund, social security'),
      FeatureLink('🔗', 'ลิงก์และแอปทางการ', 'ยื่นภาษี ประกันสังคม ว่างงาน เว็บหางาน', '/links',
          titleEn: 'Official links', subtitleEn: 'e-Filing, social security, job boards'),
    ],
  ),
];

/// คำค้นเพิ่มเติมของแต่ละเครื่องมือ: คำพ้อง ภาษาพูด ตัวย่อ และคำที่คนมักพิมพ์
/// เพิ่มคำได้เรื่อย ๆ เมื่อเจอว่าผู้ใช้ค้นแล้วไม่เจอ
const Map<String, List<String>> _keywords = {
  '/resume': ['resume', 'cv', 'ประวัติย่อ', 'ใบสมัคร', 'สมัครงาน', 'portfolio', 'พอร์ต'],
  '/interview': ['สัมภาษณ์งาน', 'interview', 'ตอบคำถาม', 'เตรียมสัมภาษณ์'],
  '/salary-negotiation': ['ขอเงินเดือน', 'เรียกเงินเดือน', 'ต่อรอง', 'expected salary', 'ขึ้นเงินเดือน'],
  '/tools/offers': ['เปรียบเทียบงาน', 'เลือกบริษัท', 'offer', 'ข้อเสนอ', 'เทียบเงินเดือน'],
  '/scams': ['โกง', 'หลอกลวง', 'แก๊งคอลเซ็นเตอร์', 'call center', 'scam', 'บัญชีม้า', 'มิจฉาชีพ'],
  '/probation': ['โปร', 'ทดลองงาน', 'ไม่ผ่านโปร', 'probation', '119'],
  '/payslip': ['สลิป', 'payslip', 'ใบแจ้งเงินเดือน', 'รายการหัก'],
  '/email-templates': ['อีเมล', 'เมล', 'email', 'ลาป่วย', 'ลางาน', 'ใบลา', 'เขียนเมล', 'cc', 'bcc', 'reply all', 'ลายเซ็น', 'signature', 'มารยาทอีเมล', 'หนังสือรับรอง', 'wfh', 'ทำงานที่บ้าน', 'เลื่อนสัมภาษณ์', 'ปฏิเสธงาน'],
  '/english': ['อังกฤษ', 'english', 'ประโยค', 'คำพูด', 'พูด', 'ประชุม', 'meeting', 'แชต', 'slack', 'teams', 'โทรศัพท์', 'วิดีโอคอล', 'แนะนำตัว', 'ฟังไม่ทัน'],
  '/glossary': ['ศัพท์', 'คำศัพท์', 'แปลว่า', 'ความหมาย', 'kpi', 'pvd'],
  '/renting': ['หอ', 'หอพัก', 'คอนโด', 'อพาร์ตเมนต์', 'ห้องเช่า', 'มัดจำ', 'ค่าไฟ', 'ค่าน้ำ'],
  '/salary': ['เงินเดือน', 'รายได้', 'เงินเข้า', 'รับจริง', 'net', 'take home', 'หักแล้วเหลือ'],
  '/financial-planning': ['งบ', 'งบประมาณ', 'ออมเงิน', 'เก็บเงิน', 'budget', 'แบ่งเงิน', 'ใช้เงิน'],
  '/tools/living': ['ค่าใช้จ่าย', 'ค่าห้อง', 'ค่ากิน', 'ค่าเดินทาง', 'กรุงเทพ', 'พออยู่'],
  '/investment': ['ลงทุน', 'หุ้น', 'กองทุน', 'invest', 'ดอกเบี้ย'],
  '/debt': ['หนี้', 'บัตรเครดิต', 'ผ่อน', 'กู้', 'สินเชื่อ', 'เครดิตบูโร', 'credit'],
  '/student-loan': ['กยศ', 'กองทุนกู้ยืม', 'ใช้หนี้ กยศ', 'student loan'],
  '/tax': ['ภาษี', 'ภาษีเงินได้', 'tax', 'คิดภาษี', 'เสียภาษี'],
  '/tax-deduction': ['ลดหย่อน', 'rmf', 'ssf', 'thai esg', 'ประกันชีวิต', 'ประหยัดภาษี'],
  '/tax-filing': ['ยื่นภาษี', 'efiling', 'e-filing', 'ภงด', 'ภ.ง.ด.', '50 ทวิ', 'ขอคืนภาษี', 'คืนภาษี'],
  '/tools/freelance-tax': ['ฟรีแลนซ์', 'freelance', 'หัก ณ ที่จ่าย', 'รับจ้าง', '3%'],
  '/social-security': ['ประกันสังคม', 'ประกัน', 'สปส', 'sso', 'เงินสมทบ', 'มาตรา 33', 'มาตรา 39', 'มาตรา 40', 'ม.39', 'ม.40'],
  '/sso-benefits': ['ทำฟัน', 'ขูดหินปูน', 'หาหมอ', 'โรงพยาบาล', 'ตรวจสุขภาพ', 'สิทธิประกันสังคม'],
  '/tools/unemployment': ['ว่างงาน', 'ตกงาน', 'โดนไล่ออก', 'ไล่ออก', 'ไล่ออกจากงาน', 'เลิกจ้าง', 'ถูกเลิกจ้าง', 'เงินชดเชยว่างงาน'],
  '/labor': ['กฎหมาย', 'สิทธิลูกจ้าง', 'นายจ้าง', 'ค่าชดเชย', 'เลิกจ้าง', 'ถูกเลิกจ้าง', 'ไล่ออก', 'ไล่ออกจากงาน', 'โดนไล่ออก', 'บังคับลาออก', 'ไม่จ่ายเงินเดือน', 'ร้องเรียน'],
  '/tools/ot': ['ot', 'โอที', 'ล่วงเวลา', 'ทำงานวันหยุด', 'overtime'],
  '/resigning': ['ลาออก', 'ย้ายงาน', 'เปลี่ยนงาน', 'ออกจากงาน', 'resign', 'ใบลาออก'],
  '/government-jobs': ['ราชการ', 'ข้าราชการ', 'รับราชการ', 'สอบ ก.พ.', 'สอบกพ', 'ภาค ก', 'พนักงานราชการ', 'ลูกจ้างชั่วคราว', 'กบข', 'บำนาญ', 'สวัสดิการข้าราชการ', 'เบิกกรมบัญชีกลาง', 'รัฐวิสาหกิจ', 'government', 'civil service'],
  '/links': ['ลิงก์', 'เว็บ', 'แอป', 'หางาน', 'เว็บหางาน'],
};

/// ลิงก์ตรงไปเรื่องเดียวในหน้ากฎหมายแรงงาน เช่น /labor/situation/3
String laborSituationRoute(int index) => '/labor/situation/$index';

/// ปัญหาแต่ละเรื่องในหน้ากฎหมายแรงงาน ค้นเจอแล้วเปิดตรงเรื่องนั้นได้เลย ไม่ต้องไล่หาในหน้ารวม
final List<FeatureLink> laborSituationLinks = [
  for (var i = 0; i < laborSituations.length; i++)
    FeatureLink(
      laborSituations[i].emoji,
      laborSituations[i].title,
      laborSituations[i].subtitle,
      laborSituationRoute(i),
      titleEn: laborSituations[i].title,
      subtitleEn: laborSituations[i].subtitle,
    ),
];

/// คำค้นเพิ่มของแต่ละเรื่องในหน้ากฎหมายแรงงาน (อ้างด้วยชื่อเรื่อง เพราะลำดับอาจเปลี่ยน)
const Map<String, List<String>> _situationKeywords = {
  'ไม่มีประกันสังคม / บริษัทไม่ส่งให้': ['ไม่มีประกันสังคม', 'ไม่ส่งประกันสังคม', 'ไม่มีประกัน', 'ไม่ส่งประกัน', 'ไม่ทำประกัน', 'ไม่ทำประกันสังคม', 'ไม่ขึ้นทะเบียนประกันสังคม'],
};

List<String>? _kw(FeatureLink item) =>
    _keywords[item.route] ?? _situationKeywords[item.title];

/// ทุกอย่างที่ค้นได้: เครื่องมือในหมวดต่าง ๆ + เรื่องในหน้ากฎหมายแรงงาน
Iterable<(FeatureLink, String, String)> get _searchable sync* {
  for (final category in featureCategories) {
    for (final item in category.items) {
      yield (item, category.title, category.titleEn);
    }
  }
  for (final item in laborSituationLinks) {
    yield (item, 'กฎหมายแรงงาน', 'Labor law');
  }
}

/// ทำให้คำค้นเทียบกันได้หลวม ๆ: ตัวเล็ก ตัดช่องว่าง เครื่องหมาย
/// และตัดวรรณยุกต์/การันต์ (คนมักพิมพ์ เรซูเม / เรซูเม่ / เรซูเม้ ปน ๆ กัน)
String normalizeSearch(String text) => text
    .toLowerCase()
    .replaceAll(RegExp(r'[่-์็]'), '')
    .replaceAll(RegExp(r'[\s.\-_/,()]+'), '');

/// มีคำนี้อยู่ในข้อความไหม ยอมให้พิมพ์ผิดได้นิดหน่อย
/// (ผิด 1 ตัวอักษรเมื่อคำยาว 5+ ตัว, 2 ตัวเมื่อยาว 9+ ตัว)
bool fuzzyContains(String haystack, String needle) {
  if (needle.isEmpty) return true;
  if (haystack.contains(needle)) return true;
  final allowed = needle.length >= 9 ? 2 : (needle.length >= 5 ? 1 : 0);
  if (allowed == 0) return false;

  // ระยะแก้ไขแบบเริ่มตรงไหนของข้อความก็ได้ (approximate substring match)
  var prev = List<int>.filled(haystack.length + 1, 0);
  for (var i = 1; i <= needle.length; i++) {
    final cur = List<int>.filled(haystack.length + 1, 0);
    cur[0] = i;
    for (var j = 1; j <= haystack.length; j++) {
      final cost = needle.codeUnitAt(i - 1) == haystack.codeUnitAt(j - 1) ? 0 : 1;
      cur[j] = [prev[j - 1] + cost, prev[j] + 1, cur[j - 1] + 1].reduce((x, y) => x < y ? x : y);
    }
    prev = cur;
  }
  return prev.reduce((x, y) => x < y ? x : y) <= allowed;
}

/// ค้นหาเครื่องมือจากชื่อ คำอธิบาย หมวด และคำค้นเพิ่มเติม
/// พิมพ์หลายคำได้ (เช่น "คำนวณ ภาษี") เรียงให้ชื่อที่ตรงที่สุดขึ้นก่อน
/// ลำดับการหา: ตรงตัว → ถ้าไม่เจอ ยอมให้พิมพ์ผิดนิดหน่อย + หาคำของเครื่องมือในประโยค
List<FeatureLink> searchFeatures(String query) {
  final words = query
      .trim()
      .split(RegExp(r'\s+'))
      .map(normalizeSearch)
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) return const [];

  final exact = _search(words, fuzzy: false);
  if (exact.isNotEmpty) return _withRelated(exact);

  // ไม่เจอตรงตัว: เอาที่ใกล้เคียง (พิมพ์ผิดนิดหน่อย) ขึ้นก่อน ตามด้วยที่มีคำอยู่ในประโยค
  final fuzzy = _search(words, fuzzy: true);
  final contained = _searchContained(normalizeSearch(query));
  return _withRelated([
    ...fuzzy,
    for (final item in contained)
      if (!fuzzy.contains(item)) item,
  ]);
}

/// เรื่องที่คนค้นมักต้องทำต่อ พ่วงไว้ท้ายผลค้นหา
/// เช่น ตกงาน: นอกจากเงินทดแทนว่างงาน ก็ต้องหางานใหม่ด้วย
const Map<String, List<String>> _related = {
  '/tools/unemployment': ['/resume', '/interview', '/links', '/government-jobs'],
};

/// ดูจากผลอันดับแรก (เรื่องที่ตรงที่สุด) แล้วพ่วงเรื่องที่ต้องทำต่อไว้ท้าย ไม่ซ้ำของเดิม
List<FeatureLink> _withRelated(List<FeatureLink> results) {
  if (results.isEmpty) return results;
  final out = [...results];
  for (final route in _related[results.first.route] ?? const <String>[]) {
    final item = featureByRoute(route);
    if (item != null && !out.contains(item)) out.add(item);
  }
  return out;
}

final _shortLatin = RegExp(r'^[a-z0-9]{1,3}$');

/// คำอังกฤษสั้น ๆ (เช่น OT, CV) ต้องเจอเป็นคำเต็ม ไม่ให้ "ot" ไปเจอใน "negotiation"
bool _has(String raw, String normalized, String word) {
  if (_shortLatin.hasMatch(word)) {
    return RegExp('(^|[^a-z0-9])${RegExp.escape(word)}([^a-z0-9]|\$)').hasMatch(raw);
  }
  return normalized.contains(word);
}

List<FeatureLink> _search(List<String> words, {required bool fuzzy}) {
  final scored = <(FeatureLink, int)>[];
  for (final (item, categoryTitle, categoryTitleEn) in _searchable) {
    {
      final titleRaw = '${item.title} ${item.titleEn}'.toLowerCase();
      final title = normalizeSearch(titleRaw);
      final allRaw = [
        item.title,
        item.subtitle,
        item.titleEn,
        item.subtitleEn,
        categoryTitle,
        categoryTitleEn,
        ...?_kw(item),
      ].join(' ').toLowerCase();
      final all = normalizeSearch(allRaw);

      var score = 0;
      var matched = true;
      for (final word in words) {
        if (_has(titleRaw, title, word)) {
          score += title.startsWith(word) ? 4 : 3;
        } else if (_has(allRaw, all, word)) {
          score += 2;
        } else if (fuzzy && fuzzyContains(all, word)) {
          score += 1;
        } else {
          matched = false;
          break;
        }
      }
      if (matched) scored.add((item, score));
    }
  }

  scored.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final entry in scored) entry.$1];
}

/// พิมพ์มาเป็นประโยคติดกัน (เช่น "ขอเงินคืนภาษียังไง" "ทำไมไม่มีประกันสังคม")
/// 1) หาว่ามีชื่อหรือคำค้นของเครื่องมือไหนอยู่ในประโยค
/// 2) เอาคำที่เจอไปหาเครื่องมืออื่นที่พูดถึงเรื่องเดียวกันด้วย (เช่น "ประกันสังคม" → สิทธิประกันสังคม, เงินว่างงาน)
/// เรียง: เจอตรงคำค้น > คำนั้นอยู่ในชื่อเครื่องมือ > อยู่ในคำอธิบาย
List<FeatureLink> _searchContained(String query) {
  final found = <String>{};
  for (final (item, _, _) in _searchable) {
    {
      for (final term in [item.title, item.titleEn, ...?_kw(item)]) {
        final t = normalizeSearch(term);
        if (t.length >= 3 && query.contains(t)) found.add(t);
      }
    }
  }
  if (found.isEmpty) return const [];

  final scored = <(FeatureLink, int)>[];
  for (final (item, _, _) in _searchable) {
    {
      final terms = [item.title, item.titleEn, ...?_kw(item)].map(normalizeSearch).toSet();
      final title = normalizeSearch('${item.title} ${item.titleEn}');
      final all = normalizeSearch(
        [item.title, item.subtitle, item.titleEn, item.subtitleEn, ...?_kw(item)].join(' '),
      );
      var best = 0;
      for (final t in found) {
        final score = terms.contains(t)
            ? t.length * 10
            : title.contains(t)
                ? t.length * 5
                : all.contains(t)
                    ? t.length * 2
                    : 0;
        if (score > best) best = score;
      }
      if (best > 0) scored.add((item, best));
    }
  }
  scored.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final entry in scored.take(6)) entry.$1];
}

FeatureLink? featureByRoute(String route) {
  for (final category in featureCategories) {
    for (final item in category.items) {
      if (item.route == route) return item;
    }
  }
  return null;
}

/// เครื่องมือแนะนำบนหน้าหลัก ตามสถานะในโปรไฟล์และช่วงเวลาของปี (สูงสุด 4 อย่าง)
List<FeatureLink> recommendedFor(UserProfile? profile, DateTime date) {
  final routes = <String>[];
  final hasIncome = profile?.hasJob ?? false;

  // ช่วงยื่นภาษี / ช่วงลดหย่อนปลายปี ขึ้นก่อน
  if (hasIncome && date.month <= 4) routes.add('/tax-filing');
  if (hasIncome && date.month >= 11) routes.add('/tax-deduction');
  // ช่วงผ่อน กยศ. รายปี (ครบกำหนด 5 ก.ค.)
  if ((profile?.hasStudentLoan ?? false) && date.month >= 6 && date.month <= 7) {
    routes.add('/student-loan');
  }

  switch (profile?.status) {
    case null:
      routes.addAll(['/salary', '/resume', '/labor', '/tax']);
    case CareerStatus.seeking:
      routes.addAll(['/resume', '/interview', '/scams', '/tools/offers']);
    case CareerStatus.working:
      routes.addAll(['/salary', '/payslip', '/probation', '/sso-benefits']);
    case CareerStatus.freelance:
      routes.addAll(['/tools/freelance-tax', '/financial-planning', '/tools/living', '/tax-filing']);
    case CareerStatus.furtherStudy:
      routes.addAll(['/financial-planning', '/tools/living', '/resume', '/scams']);
  }

  if (profile?.hasStudentLoan ?? false) routes.add('/student-loan');

  final seen = <String>{};
  return [
    for (final route in routes)
      if (seen.add(route)) ?featureByRoute(route),
  ].take(4).toList();
}
