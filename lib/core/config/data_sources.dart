/// หน่วยงานที่เป็นแหล่งข้อมูลอ้างอิงในแอป
class DataSource {
  final String name;
  final String url;

  /// ชื่อภาษาอังกฤษ (ว่าง = ใช้ชื่อไทย)
  final String nameEn;

  const DataSource(this.name, this.url, {this.nameEn = ''});
}

class DataSources {
  DataSources._();

  static const revenueDepartment = DataSource(
    'กรมสรรพากร',
    'https://www.rd.go.th',
    nameEn: 'Revenue Department',
  );

  static const socialSecurityOffice = DataSource(
    'สำนักงานประกันสังคม',
    'https://www.sso.go.th',
    nameEn: 'Social Security Office',
  );

  static const laborProtection = DataSource(
    'กรมสวัสดิการและคุ้มครองแรงงาน',
    'https://www.labour.go.th',
    nameEn: 'Dept. of Labour Protection',
  );

  /// ตัวบท พ.ร.บ.คุ้มครองแรงงาน ทุกฉบับแก้ไข + ฉบับปรับปรุงล่าสุด (กองนิติการ กรมสวัสดิการฯ)
  static const laborProtectionAct = DataSource(
    'พ.ร.บ.คุ้มครองแรงงาน (กรมสวัสดิการและคุ้มครองแรงงาน)',
    'https://legal.labour.go.th/%E0%B8%81%E0%B8%8E%E0%B8%AB%E0%B8%A1%E0%B8%B2%E0%B8%A2?id=17',
    nameEn: 'Labour Protection Act (Dept. of Labour Protection)',
  );

  /// ตัวบท พ.ร.บ.ประกันสังคม และที่แก้ไขเพิ่มเติม (เว็บสำนักงานประกันสังคม)
  static const socialSecurityAct = DataSource(
    'พ.ร.บ.ประกันสังคม (สำนักงานประกันสังคม)',
    'https://www.sso.go.th/wpr/main/law/%E0%B8%9E%E0%B8%A3%E0%B8%B0%E0%B8%A3%E0%B8%B2%E0%B8%8A%E0%B8%9A%E0%B8%B1%E0%B8%8D%E0%B8%8D%E0%B8%B1%E0%B8%95%E0%B8%B4_category_list-label_1_106_0',
    nameEn: 'Social Security Act (Social Security Office)',
  );

  static const consumerProtection = DataSource(
    'สคบ.',
    'https://www.ocpb.go.th',
    nameEn: 'OCPB',
  );

  static const policeOnline = DataSource(
    'แจ้งความออนไลน์ (ตำรวจ)',
    'https://www.thaipoliceonline.go.th',
    nameEn: 'Police online report',
  );
}
