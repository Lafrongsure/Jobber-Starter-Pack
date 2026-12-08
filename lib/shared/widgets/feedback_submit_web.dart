import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// ส่งคำตอบเข้า Google Form ตรงจากเบราว์เซอร์ (ผู้ใช้ไม่ต้องออกจากแอป)
/// Google ไม่ส่งผลตอบกลับให้อ่าน (no-cors) จึงถือว่าส่งสำเร็จถ้าไม่มี error
Future<bool> postForm(String url, Map<String, String> fields) async {
  try {
    final body = web.URLSearchParams();
    fields.forEach((key, value) => body.append(key, value));
    await web.window
        .fetch(
          url.toJS,
          web.RequestInit(method: 'POST', mode: 'no-cors', body: body),
        )
        .toDart;
    return true;
  } catch (_) {
    return false;
  }
}

/// อัปโหลดรูปไป Cloudinary แบบ unsigned preset แล้วคืนลิงก์รูป (null = ไม่สำเร็จ)
Future<String?> uploadImage({
  required String cloudName,
  required String preset,
  required List<int> bytes,
  required String filename,
}) async {
  try {
    final data = Uint8List.fromList(bytes);
    final blob = web.Blob(<JSAny>[data.toJS].toJS);
    final form = web.FormData()
      ..append('file', blob, filename)
      ..append('upload_preset', preset.toJS);
    final response = await web.window
        .fetch(
          'https://api.cloudinary.com/v1_1/$cloudName/image/upload'.toJS,
          web.RequestInit(method: 'POST', body: form),
        )
        .toDart;
    if (!response.ok) return null;
    final text = (await response.text().toDart).toDart;
    final url = (jsonDecode(text) as Map<String, dynamic>)['secure_url'];
    return url is String ? url : null;
  } catch (_) {
    return null;
  }
}
