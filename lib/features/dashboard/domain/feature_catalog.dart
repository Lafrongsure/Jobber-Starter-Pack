import 'package:flutter/material.dart';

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
    subtitleEn: 'Resume, interviews, salary talk',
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
    ],
  ),
  FeatureCategory(
    title: 'เงินเดือนและการเงิน',
    subtitle: 'เงินเดือนสุทธิ สลิป วางแผนใช้เงิน',
    titleEn: 'Salary & money',
    subtitleEn: 'Net pay, payslip, budgeting',
    icon: Icons.payments_outlined,
    color: Colors.teal,
    items: [
      FeatureLink('💰', 'เงินเดือนสุทธิ', 'หักภาษีและประกันสังคมแล้วเหลือเท่าไร', '/salary',
          titleEn: 'Net salary', subtitleEn: 'Take-home pay after tax & social security'),
      FeatureLink('📄', 'อ่านสลิปเงินเดือน', 'เข้าใจทุกบรรทัดในสลิป', '/payslip',
          titleEn: 'Read your payslip', subtitleEn: 'Understand every line'),
      FeatureLink('📊', 'วางแผนแบ่งเงิน', 'จำเป็น ออม ลงทุน ใช้เล่น', '/financial-planning',
          titleEn: 'Budget your salary', subtitleEn: 'Needs, savings, investing, fun'),
      FeatureLink('🏙️', 'ค่าครองชีพในเมือง', 'เงินเดือนนี้พออยู่กรุงเทพฯ ไหม', '/tools/living',
          titleEn: 'Cost of living', subtitleEn: 'Can your salary cover city life?'),
      FeatureLink('📈', 'เริ่มต้นลงทุน', 'พื้นฐานสำหรับมือใหม่', '/investment',
          titleEn: 'Start investing', subtitleEn: 'Basics for beginners'),
      FeatureLink('💳', 'เครดิตและหนี้', 'จัดการหนี้ สร้างเครดิตที่ดี', '/debt',
          titleEn: 'Credit & debt', subtitleEn: 'Manage debt, build good credit'),
    ],
  ),
  FeatureCategory(
    title: 'ภาษี',
    subtitle: 'คำนวณ ลดหย่อน ยื่นภาษี ฟรีแลนซ์',
    titleEn: 'Tax',
    subtitleEn: 'Calculate, deductions, filing, freelance',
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
    title: 'สิทธิพนักงาน',
    subtitle: 'กฎหมายแรงงาน ทดลองงาน ประกันสังคม OT',
    titleEn: 'Employee rights',
    subtitleEn: 'Labor law, probation, social security, OT',
    icon: Icons.gavel,
    color: Colors.red,
    items: [
      FeatureLink('⚖️', 'กฎหมายแรงงาน', 'เจอปัญหาแบบไหน ทำอะไรได้บ้าง', '/labor',
          titleEn: 'Labor law', subtitleEn: 'Your rights and what to do'),
      FeatureLink('🏥', 'ประกันสังคม', 'เงินสมทบและสิทธิที่ได้', '/social-security',
          titleEn: 'Social security', subtitleEn: 'Contributions and benefits'),
      FeatureLink('🦷', 'สิทธิประกันสังคมที่ใช้ได้', 'ทำฟัน ตรวจสุขภาพ เปลี่ยนโรงพยาบาล', '/sso-benefits',
          titleEn: 'Using your SSO benefits', subtitleEn: 'Dental, health checks, changing hospital'),
      FeatureLink('💼', 'ช่วงทดลองงาน', 'สิทธิช่วงโปร 119 วัน ทำยังไงให้ผ่าน', '/probation',
          titleEn: 'Probation period', subtitleEn: 'Your rights, the 119-day rule, passing'),
      FeatureLink('🚪', 'ลาออกและเปลี่ยนงาน', 'แจ้งล่วงหน้า PVD ประกันสังคม', '/resigning',
          titleEn: 'Resigning', subtitleEn: 'Notice, provident fund, social security'),
      FeatureLink('⏰', 'คำนวณค่า OT', 'OT วันทำงาน วันหยุด ได้กี่บาท', '/tools/ot',
          titleEn: 'OT calculator', subtitleEn: 'Overtime and holiday pay'),
      FeatureLink('🧾', 'เงินทดแทนว่างงาน', 'ลาออก/ถูกเลิกจ้าง ได้เงินประกันสังคมเท่าไร', '/tools/unemployment',
          titleEn: 'Unemployment benefit', subtitleEn: 'What social security pays if you leave'),
    ],
  ),
  FeatureCategory(
    title: 'สื่อสารในที่ทำงาน',
    subtitle: 'อีเมลงาน ภาษาอังกฤษ',
    titleEn: 'Workplace communication',
    subtitleEn: 'Work emails, English',
    icon: Icons.forum_outlined,
    color: Colors.amber,
    items: [
      FeatureLink('✉️', 'อีเมลงาน', 'template ไทย-อังกฤษ กรอกแล้วคัดลอก', '/email-templates',
          titleEn: 'Work emails', subtitleEn: 'Thai/English templates, fill & copy'),
      FeatureLink('🇬🇧', 'ภาษาอังกฤษในที่ทำงาน', 'ประโยคที่ใช้บ่อย', '/english',
          titleEn: 'English at work', subtitleEn: 'Useful phrases'),
    ],
  ),
  FeatureCategory(
    title: 'ข้อมูลที่ควรรู้',
    subtitle: 'กยศ. เช่าห้อง มิจฉาชีพ ศัพท์ ลิงก์',
    titleEn: 'Good to know',
    subtitleEn: 'Student loan, renting, scams, glossary, links',
    icon: Icons.menu_book_outlined,
    color: Colors.purple,
    items: [
      FeatureLink('🎓', 'กยศ. หลังเรียนจบ', 'ปลอดหนี้ งวดแรก หักผ่านนายจ้าง', '/student-loan',
          titleEn: 'Student loan (กยศ.)', subtitleEn: 'Grace period, first payment, payroll deduction'),
      FeatureLink('🏠', 'เช่าห้องครั้งแรก', 'สิทธิผู้เช่า ค่าน้ำไฟ เงินประกัน', '/renting',
          titleEn: 'First-time renting', subtitleEn: 'Tenant rights, utilities, deposit'),
      FeatureLink('🚨', 'รู้ทันมิจฉาชีพ', 'งานหลอก บัญชีม้า โดนหลอกต้องทำไง', '/scams',
          titleEn: 'Avoiding scams', subtitleEn: 'Fake jobs, mule accounts, what to do'),
      FeatureLink('📖', 'ศัพท์ที่ทำงาน', 'KPI, Probation, 50 ทวิ, PVD ฯลฯ', '/glossary',
          titleEn: 'Workplace glossary', subtitleEn: 'KPI, Probation, 50 Tawi, PVD…'),
      FeatureLink('🔗', 'ลิงก์และแอปทางการ', 'ยื่นภาษี ประกันสังคม ว่างงาน หางาน', '/links',
          titleEn: 'Official links', subtitleEn: 'e-Filing, social security, job boards'),
    ],
  ),
];

/// ค้นหาเครื่องมือจากชื่อหรือคำอธิบาย
List<FeatureLink> searchFeatures(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];

  return [
    for (final category in featureCategories)
      for (final item in category.items)
        if ([
          item.title,
          item.subtitle,
          item.titleEn,
          item.subtitleEn,
          category.title,
          category.titleEn,
        ].any((text) => text.toLowerCase().contains(q)))
          item,
  ];
}
