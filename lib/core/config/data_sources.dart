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
