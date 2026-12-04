/// ลิงก์ของแอป
class AppInfo {
  AppInfo._();

  /// เว็บเดโมบน GitHub Pages (ใช้ทำ QR / แชร์ให้เพื่อน)
  static const String webUrl =
      'https://lafrongsure.github.io/Jobber-Starter-Pack/';

  /// ลิงก์ Google Form สำหรับส่งความคิดเห็น
  /// ปล่อยว่าง = ซ่อนปุ่ม "ส่งความคิดเห็น"
  static const String feedbackFormUrl = '';

  /// รหัสช่อง "หน้าที่เจอปัญหา" ในฟอร์ม เช่น 'entry.123456789'
  /// ใส่แล้วฟอร์มจะกรอกชื่อหน้าให้อัตโนมัติ (ปล่อยว่างได้)
  static const String feedbackPageEntry = '';
}
