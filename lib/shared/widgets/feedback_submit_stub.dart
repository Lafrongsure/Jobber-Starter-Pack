/// นอกเว็บ (มือถือ/เทสต์): ส่งตรงไม่ได้ ให้ไปเปิดฟอร์มแทน
Future<bool> postForm(String url, Map<String, String> fields) async => false;

/// นอกเว็บ: ยังไม่รองรับการแนบรูป
Future<String?> uploadImage({
  required String cloudName,
  required String preset,
  required List<int> bytes,
  required String filename,
}) async =>
    null;
