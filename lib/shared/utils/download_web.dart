import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// บนเว็บ: สร้างไฟล์ในเบราว์เซอร์แล้วสั่งดาวน์โหลด (หรือเปิดด้วยแอปที่รองรับ)
Future<bool> downloadTextFile(String fileName, String content, String mimeType) async {
  try {
    final bytes = Uint8List.fromList(utf8.encode(content));
    final blob = web.Blob(
      <JSAny>[bytes.toJS].toJS,
      web.BlobPropertyBag(type: mimeType),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.document.createElement('a') as web.HTMLAnchorElement
      ..href = url
      ..download = fileName;
    web.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
    // ปล่อยลิงก์ทีหลัง บางเบราว์เซอร์ (เช่น Safari) ยังอ่านไฟล์ไม่ทันถ้าลบทันที
    Future<void>.delayed(const Duration(seconds: 30), () => web.URL.revokeObjectURL(url));
    return true;
  } catch (_) {
    return false;
  }
}
