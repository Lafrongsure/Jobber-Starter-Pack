import 'dart:js_interop';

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
