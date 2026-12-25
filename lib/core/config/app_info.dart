/// ลิงก์ของแอป
class AppInfo {
  AppInfo._();

  /// เว็บเดโมบน GitHub Pages (ใช้ทำ QR / แชร์ให้เพื่อน)
  static const String webUrl =
      'https://lafrongsure.github.io/Jobber-Starter-Pack/';

  /// ลิงก์ Google Form สำหรับส่งความคิดเห็น
  /// ปล่อยว่าง = ซ่อนปุ่ม "ส่งความคิดเห็น"
  static const String feedbackFormUrl =
      'https://docs.google.com/forms/d/e/1FAIpQLSe_RNvKXuCVHOOGxQo7Gg3MhrLyV4IYOK-ngeg7U0OCDlL-6w/viewform';

  /// รหัสช่องในฟอร์ม (ดูจากลิงก์ "กรอกไว้ล่วงหน้า") เช่น 'entry.123456789'
  /// ช่องหน้าที่ใช้อยู่ / ประเภท / ข้อความ
  static const String feedbackPageEntry = 'entry.402541474';
  static const String feedbackTypeEntry = 'entry.1898213003';
  static const String feedbackMessageEntry = 'entry.1669851080';

  /// Cloudinary สำหรับแนบรูปใน feedback (ว่าง = ซ่อนปุ่มแนบรูป)
  /// cloud name ดูได้ที่หน้า Dashboard / preset ต้องเป็นแบบ Unsigned
  static const String cloudinaryCloudName = 'xdlo7wm7';
  static const String cloudinaryUploadPreset = 'jobber_feedback';

  /// GoatCounter สำหรับนับจำนวนคนเข้าแต่ละหน้า (ว่าง = ไม่นับ)
  /// ใส่แค่ Code ที่ตั้งตอนสมัคร เช่น 'jobber' (ดูสถิติที่ jobber.goatcounter.com)
  static const String goatCounterCode = 'jobber-starter-pack';
}
