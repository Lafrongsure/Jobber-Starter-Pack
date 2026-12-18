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

  /// ตัวบท พ.ร.บ.คุ้มครองแรงงาน พ.ศ. 2541 ฉบับปรับปรุงล่าสุด (รวมฉบับที่ 9 พ.ศ. 2568) ไฟล์ PDF
  /// จากหน้ากฎหมายของกองนิติการ กรมสวัสดิการและคุ้มครองแรงงาน (legal.labour.go.th/กฎหมาย?id=17)
  static const laborProtectionAct = DataSource(
    'พ.ร.บ.คุ้มครองแรงงาน ฉบับปรับปรุงล่าสุด',
    'https://legal.labour.go.th/images/law/Protection2541/2568_protectionpdf.pdf',
    nameEn: 'Labour Protection Act (Dept. of Labour Protection)',
  );

  /// ตัวบท พ.ร.บ.ประกันสังคม พ.ศ. 2533 และที่แก้ไขเพิ่มเติม (ฉบับรวม) ไฟล์ PDF
  /// จากหน้า "พระราชบัญญัติ" ของเว็บสำนักงานประกันสังคม (sso.go.th > กฎหมาย ระเบียบ)
  static const socialSecurityAct = DataSource(
    'พ.ร.บ.ประกันสังคม และที่แก้ไขเพิ่มเติม',
    'https://www.sso.go.th/wpr/assets/upload/files_storage/sso_th/44f803b3b47fc4ff34da59410ae8680c.pdf',
    nameEn: 'Social Security Act (Social Security Office)',
  );

  static const ocscJobs = DataSource(
    'สำนักงาน ก.พ. (สมัครสอบ)',
    'https://job3.ocsc.go.th',
    nameEn: 'OCSC (civil service exams)',
  );

  static const comptrollerGeneral = DataSource(
    'กรมบัญชีกลาง',
    'https://www.cgd.go.th',
    nameEn: "Comptroller General's Department",
  );

  static const gpf = DataSource(
    'กบข.',
    'https://www.gpf.or.th',
    nameEn: 'Government Pension Fund (GPF)',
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
