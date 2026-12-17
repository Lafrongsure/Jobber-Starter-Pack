import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// นับจำนวนคนเข้าแต่ละหน้าด้วย GoatCounter
/// ไม่ใช้คุกกี้ ไม่เก็บข้อมูลส่วนตัว และไม่ส่งสิ่งที่ผู้ใช้กรอก ส่งแค่ชื่อหน้า
/// GoatCounter ไม่นับตอนเปิดจาก localhost อยู่แล้ว เลยไม่ปนกับตอนทดสอบ
bool _enabled = false;
bool _ready = false;
final List<String> _queue = [];

void startAnalytics(String code) {
  if (_enabled || code.isEmpty) return;
  _enabled = true;

  // ปิดการนับอัตโนมัติ เพราะแอป Flutter เปลี่ยนหน้าโดยไม่โหลดใหม่ เราจะนับเองทุกครั้งที่เปลี่ยนหน้า
  final settings = JSObject()..setProperty('no_onload'.toJS, true.toJS);
  globalContext.setProperty('goatcounter'.toJS, settings);

  final script = web.document.createElement('script') as web.HTMLScriptElement
    ..async = true
    ..src = 'https://gc.zgo.at/count.js';
  script.setAttribute('data-goatcounter', 'https://$code.goatcounter.com/count');
  script.onload = ((web.Event _) {
    _ready = true;
    for (final path in _queue) {
      _send(path);
    }
    _queue.clear();
  }).toJS;
  web.document.head?.append(script);
}

void countPage(String path) {
  if (!_enabled) return;
  if (_ready) {
    _send(path);
  } else if (_queue.length < 20) {
    _queue.add(path);
  }
}

void _send(String path) {
  final gc = globalContext.getProperty<JSObject?>('goatcounter'.toJS);
  if (gc == null || !gc.has('count')) return;
  final options = JSObject()..setProperty('path'.toJS, path.toJS);
  gc.callMethod('count'.toJS, options);
}
