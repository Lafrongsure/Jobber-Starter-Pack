/// คำศัพท์ที่เจอบ่อยในที่ทำงาน
class GlossaryTerm {
  final String term;
  final String meaning;

  const GlossaryTerm(this.term, this.meaning);
}

const List<GlossaryTerm> glossaryTerms = [
  GlossaryTerm('Probation (ทดลองงาน)',
      'ช่วงแรกของการทำงาน มักไม่เกิน 119 วัน บริษัทประเมินว่าจะจ้างต่อไหม ช่วงนี้นับเป็นอายุงานด้วย'),
  GlossaryTerm('KPI',
      'Key Performance Indicator ตัวชี้วัดผลงานที่ใช้ประเมิน เช่น ยอดขาย จำนวนงานที่ส่งตรงเวลา'),
  GlossaryTerm('OKR',
      'Objectives and Key Results การตั้งเป้าหมายและผลลัพธ์ที่วัดได้ ใช้วางแผนงานรายไตรมาส'),
  GlossaryTerm('Notice period',
      'ระยะเวลาแจ้งล่วงหน้าก่อนลาออก ตามที่สัญญาจ้างกำหนด หลายบริษัทกำหนด 30 วัน'),
  GlossaryTerm('PVD (กองทุนสำรองเลี้ยงชีพ)',
      'เงินออมเพื่อเกษียณ หักจากเงินเดือนเรา และบริษัทสมทบเพิ่มให้ ส่วนที่เราสะสมใช้ลดหย่อนภาษีได้'),
  GlossaryTerm('ประกันสังคมมาตรา 33',
      'สำหรับลูกจ้างที่มีนายจ้าง หัก 5% ของค่าจ้าง (มีเพดาน) นายจ้างสมทบอีก 5%'),
  GlossaryTerm('ประกันสังคมมาตรา 39',
      'สำหรับคนที่เคยเป็นมาตรา 33 แล้วลาออก สมัครต่อเองภายใน 6 เดือนเพื่อรักษาสิทธิ'),
  GlossaryTerm('ประกันสังคมมาตรา 40',
      'สำหรับฟรีแลนซ์หรือคนทำงานอิสระที่ไม่มีนายจ้าง สมัครเองโดยสมัครใจ'),
  GlossaryTerm('50 ทวิ',
      'หนังสือรับรองการหักภาษี ณ ที่จ่าย ใช้ประกอบการยื่นภาษี ขอจากบริษัทหรือผู้ว่าจ้าง'),
  GlossaryTerm('ภ.ง.ด.91',
      'แบบยื่นภาษีเงินได้ประจำปีสำหรับคนที่มีรายได้จากเงินเดือนอย่างเดียว'),
  GlossaryTerm('ภ.ง.ด.90',
      'แบบยื่นภาษีเงินได้ประจำปีสำหรับคนที่มีรายได้ประเภทอื่น เช่น ฟรีแลนซ์ ค่าเช่า'),
  GlossaryTerm('หัก ณ ที่จ่าย',
      'ภาษีที่ถูกหักไว้ก่อนตอนได้รับเงิน เช่น ฟรีแลนซ์ถูกหัก 3% ตอนยื่นภาษีจะรู้ว่าต้องจ่ายเพิ่มหรือได้คืน'),
  GlossaryTerm('OT (ค่าล่วงเวลา)',
      'ค่าจ้างเมื่อทำงานเกินเวลาปกติ วันทำงานได้อย่างน้อย 1.5 เท่า OT วันหยุดได้อย่างน้อย 3 เท่า'),
  GlossaryTerm('ค่าชดเชย',
      'เงินที่ได้เมื่อถูกเลิกจ้างโดยไม่มีความผิดร้ายแรง ตามอายุงาน 30–400 วันของค่าจ้าง'),
  GlossaryTerm('เงินทดแทนว่างงาน',
      'เงินจากประกันสังคมเมื่อตกงาน ถูกเลิกจ้างได้ 50% ลาออกได้ 30% ของค่าจ้าง ต้องขึ้นทะเบียนภายใน 30 วัน'),
  GlossaryTerm('Gross / Net salary',
      'Gross คือเงินเดือนก่อนหัก Net คือเงินที่ได้รับจริงหลังหักภาษี ประกันสังคม และอื่น ๆ'),
  GlossaryTerm('Package',
      'ผลตอบแทนทั้งหมดที่บริษัทเสนอ เงินเดือน โบนัส สวัสดิการ ประกันสุขภาพ ฯลฯ'),
  GlossaryTerm('Hybrid / WFH',
      'รูปแบบการทำงานที่เข้าออฟฟิศบางวัน (Hybrid) หรือทำงานจากบ้าน (Work From Home)'),
  GlossaryTerm('Onboarding',
      'ช่วงปฐมนิเทศและเรียนรู้งานของพนักงานใหม่'),
  GlossaryTerm('Deadline / ASAP',
      'Deadline คือกำหนดส่ง ASAP (As Soon As Possible) คือให้เร็วที่สุดเท่าที่ทำได้'),
  GlossaryTerm('FYI / CC / BCC',
      'FYI แจ้งให้ทราบ CC ส่งสำเนาให้คนที่ควรรู้ BCC ส่งสำเนาแบบคนอื่นไม่เห็น'),
  GlossaryTerm('Headcount',
      'จำนวนพนักงานหรือตำแหน่งที่บริษัทได้รับอนุมัติให้จ้าง'),
  GlossaryTerm('Reference (บุคคลอ้างอิง)',
      'คนที่บริษัทอาจโทรถามเกี่ยวกับเรา เช่น อาจารย์ที่ปรึกษา หัวหน้าตอนฝึกงาน ควรขออนุญาตก่อนใส่ชื่อ'),
  GlossaryTerm('Background check',
      'การตรวจสอบประวัติก่อนรับเข้าทำงาน เช่น วุฒิการศึกษา ประวัติการทำงาน'),
];

List<GlossaryTerm> searchGlossary(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return glossaryTerms;

  return glossaryTerms
      .where((t) =>
          t.term.toLowerCase().contains(q) ||
          t.meaning.toLowerCase().contains(q))
      .toList();
}

/// ลิงก์และแอปทางการที่เด็กจบใหม่ใช้บ่อย
class UsefulLink {
  final String emoji;
  final String title;
  final String description;
  final String url;

  const UsefulLink(this.emoji, this.title, this.description, this.url);
}

class LinkGroup {
  final String title;
  final List<UsefulLink> links;

  const LinkGroup(this.title, this.links);
}

const List<LinkGroup> linkGroups = [
  LinkGroup('🧾 ภาษี', [
    UsefulLink('💻', 'ยื่นภาษีออนไลน์ (e-Filing)',
        'กรมสรรพากร ยื่น ภ.ง.ด.90/91 และติดตามเงินคืน', 'https://efiling.rd.go.th'),
    UsefulLink('🏛️', 'กรมสรรพากร', 'ข่าวสิทธิลดหย่อนและกำหนดยื่นภาษีล่าสุด · โทร 1161',
        'https://www.rd.go.th'),
  ]),
  LinkGroup('🏥 ประกันสังคมและว่างงาน', [
    UsefulLink('🏥', 'สำนักงานประกันสังคม',
        'เช็กสิทธิ เงินสมทบ เลือกโรงพยาบาล (แอป SSO Connect) · โทร 1506', 'https://www.sso.go.th'),
    UsefulLink('📝', 'ขึ้นทะเบียนว่างงาน',
        'กรมการจัดหางาน ต้องขึ้นทะเบียนภายใน 30 วันหลังออกจากงาน', 'https://e-service.doe.go.th'),
  ]),
  LinkGroup('⚖️ สิทธิแรงงาน', [
    UsefulLink('⚖️', 'กรมสวัสดิการและคุ้มครองแรงงาน',
        'ปรึกษาและร้องเรียนเรื่องค่าจ้าง เลิกจ้าง OT · โทร 1546', 'https://www.labour.go.th'),
  ]),
  LinkGroup('🎓 กยศ.', [
    UsefulLink('🎓', 'กองทุนเงินให้กู้ยืมเพื่อการศึกษา',
        'เช็กยอดหนี้และตารางผ่อนในแอป กยศ. Connect', 'https://www.studentloan.or.th'),
  ]),
  LinkGroup('🏠 เช่าที่พัก', [
    UsefulLink('🛡️', 'สคบ. (คุ้มครองผู้บริโภค)',
        'ร้องเรียนเรื่องสัญญาเช่า ค่าน้ำไฟ เงินประกัน · โทร 1166', 'https://www.ocpb.go.th'),
  ]),
  LinkGroup('💼 หางาน', [
    UsefulLink('💼', 'JobThai', 'เว็บหางานในไทย', 'https://www.jobthai.com'),
    UsefulLink('💼', 'JobsDB', 'เว็บหางานในไทย', 'https://th.jobsdb.com'),
    UsefulLink('🔗', 'LinkedIn Jobs', 'งานบริษัทข้ามชาติและสายเทค', 'https://www.linkedin.com/jobs'),
    UsefulLink('🏛️', 'กรมการจัดหางาน', 'ตำแหน่งงานและบริการหางานของรัฐ', 'https://www.doe.go.th'),
  ]),
  LinkGroup('🧠 สุขภาพใจ', [
    UsefulLink('📞', 'สายด่วนสุขภาพจิต 1323',
        'ปรึกษาฟรี 24 ชั่วโมง เมื่อเครียดหรือหมดไฟ', 'tel:1323'),
  ]),
];
