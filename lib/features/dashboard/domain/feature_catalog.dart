import 'package:flutter/material.dart';

/// 1 เครื่องมือในแอป
class FeatureLink {
  final String emoji;
  final String title;
  final String subtitle;
  final String route;

  const FeatureLink(this.emoji, this.title, this.subtitle, this.route);
}

/// หมวดบนหน้าหลัก รวมเครื่องมือที่เกี่ยวข้องกันไว้ด้วยกัน
class FeatureCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  final List<FeatureLink> items;

  const FeatureCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.items,
  });
}

const List<FeatureCategory> featureCategories = [
  FeatureCategory(
    title: 'หางาน',
    subtitle: 'เรซูเม่ สัมภาษณ์ ต่อรองเงินเดือน',
    icon: Icons.work_outline,
    color: Colors.deepOrange,
    items: [
      FeatureLink('📝', 'สร้างเรซูเม่', 'กรอกแล้วออกเป็น PDF', '/resume'),
      FeatureLink('🎤', 'คำถามสัมภาษณ์', 'คลังคำถามแต่ละสายงาน พร้อมเคล็ดลับการตอบ', '/interview'),
      FeatureLink('🤝', 'ต่อรองเงินเดือน', 'เตรียมตัวก่อนคุยเรื่องเงิน', '/salary-negotiation'),
      FeatureLink('⚖️', 'เทียบข้อเสนองาน', 'บริษัทไหนได้เงินจริงมากกว่า', '/tools/offers'),
    ],
  ),
  FeatureCategory(
    title: 'เงินเดือนและการเงิน',
    subtitle: 'เงินเดือนสุทธิ สลิป วางแผนใช้เงิน',
    icon: Icons.payments_outlined,
    color: Colors.teal,
    items: [
      FeatureLink('💰', 'เงินเดือนสุทธิ', 'หักภาษีและประกันสังคมแล้วเหลือเท่าไร', '/salary'),
      FeatureLink('📄', 'อ่านสลิปเงินเดือน', 'เข้าใจทุกบรรทัดในสลิป', '/payslip'),
      FeatureLink('📊', 'วางแผนแบ่งเงิน', 'จำเป็น ออม ลงทุน ใช้เล่น', '/financial-planning'),
      FeatureLink('🏙️', 'ค่าครองชีพในเมือง', 'เงินเดือนนี้พออยู่กรุงเทพฯ ไหม', '/tools/living'),
      FeatureLink('📈', 'เริ่มต้นลงทุน', 'พื้นฐานสำหรับมือใหม่', '/investment'),
      FeatureLink('💳', 'เครดิตและหนี้', 'จัดการหนี้ สร้างเครดิตที่ดี', '/debt'),
    ],
  ),
  FeatureCategory(
    title: 'ภาษี',
    subtitle: 'คำนวณ ลดหย่อน ฟรีแลนซ์',
    icon: Icons.receipt_long,
    color: Colors.indigo,
    items: [
      FeatureLink('🧾', 'คำนวณภาษี', 'ภาษีเงินเดือนทั้งปี', '/tax'),
      FeatureLink('🧮', 'วางแผนลดหย่อน', 'ลดหย่อนแล้วประหยัดเท่าไร', '/tax-deduction'),
      FeatureLink('🧑‍💻', 'ภาษีฟรีแลนซ์', 'โดนหัก 3% แล้วได้คืนหรือจ่ายเพิ่ม', '/tools/freelance-tax'),
    ],
  ),
  FeatureCategory(
    title: 'สิทธิพนักงาน',
    subtitle: 'กฎหมายแรงงาน ประกันสังคม OT',
    icon: Icons.gavel,
    color: Colors.red,
    items: [
      FeatureLink('⚖️', 'กฎหมายแรงงาน', 'เจอปัญหาแบบไหน ทำอะไรได้บ้าง', '/labor'),
      FeatureLink('🏥', 'ประกันสังคม', 'เงินสมทบและสิทธิที่ได้', '/social-security'),
      FeatureLink('⏰', 'คำนวณค่า OT', 'OT วันทำงาน วันหยุด ได้กี่บาท', '/tools/ot'),
      FeatureLink('🧾', 'เงินทดแทนว่างงาน', 'ลาออก/ถูกเลิกจ้าง ได้เงินประกันสังคมเท่าไร', '/tools/unemployment'),
    ],
  ),
  FeatureCategory(
    title: 'สื่อสารในที่ทำงาน',
    subtitle: 'อีเมลงาน ภาษาอังกฤษ',
    icon: Icons.forum_outlined,
    color: Colors.amber,
    items: [
      FeatureLink('✉️', 'อีเมลงาน', 'template ไทย-อังกฤษ กรอกแล้วคัดลอก', '/email-templates'),
      FeatureLink('🇬🇧', 'ภาษาอังกฤษในที่ทำงาน', 'ประโยคที่ใช้บ่อย', '/english'),
    ],
  ),
  FeatureCategory(
    title: 'ข้อมูลที่ควรรู้',
    subtitle: 'กยศ. ศัพท์ที่ทำงาน ลิงก์ทางการ',
    icon: Icons.menu_book_outlined,
    color: Colors.purple,
    items: [
      FeatureLink('🎓', 'กยศ. หลังเรียนจบ', 'ปลอดหนี้ งวดแรก หักผ่านนายจ้าง', '/student-loan'),
      FeatureLink('📖', 'ศัพท์ที่ทำงาน', 'KPI, Probation, 50 ทวิ, PVD ฯลฯ', '/glossary'),
      FeatureLink('🔗', 'ลิงก์และแอปทางการ', 'ยื่นภาษี ประกันสังคม ว่างงาน หางาน', '/links'),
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
        if (item.title.toLowerCase().contains(q) ||
            item.subtitle.toLowerCase().contains(q) ||
            category.title.toLowerCase().contains(q))
          item,
  ];
}
