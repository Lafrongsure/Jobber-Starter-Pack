/// หน่วยงานที่เป็นแหล่งข้อมูลอ้างอิงในแอป
class DataSource {
  final String name;
  final String url;

  const DataSource(this.name, this.url);
}

class DataSources {
  DataSources._();

  static const revenueDepartment = DataSource(
    'กรมสรรพากร',
    'https://www.rd.go.th',
  );

  static const socialSecurityOffice = DataSource(
    'สำนักงานประกันสังคม',
    'https://www.sso.go.th',
  );

  static const laborProtection = DataSource(
    'กรมสวัสดิการและคุ้มครองแรงงาน',
    'https://www.labour.go.th',
  );

  static const consumerProtection = DataSource(
    'สคบ.',
    'https://www.ocpb.go.th',
  );

  static const policeOnline = DataSource(
    'แจ้งความออนไลน์ (ตำรวจ)',
    'https://www.thaipoliceonline.go.th',
  );
}
