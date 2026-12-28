import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_info.dart';
import '../../core/i18n/app_language.dart';
import '../utils/analytics.dart';
import 'feedback_submit_stub.dart'
    if (dart.library.js_interop) 'feedback_submit_web.dart';

/// มีฟอร์มรับความคิดเห็นแล้วหรือยัง (ยังไม่มี = ซ่อนปุ่มทั้งหมด)
bool get feedbackEnabled => AppInfo.feedbackFormUrl.isNotEmpty;

/// แนบรูปได้หรือยัง (ต้องเป็นเว็บ และตั้งค่า Cloudinary แล้ว)
bool get imageUploadEnabled =>
    kIsWeb &&
    AppInfo.cloudinaryCloudName.isNotEmpty &&
    AppInfo.cloudinaryUploadPreset.isNotEmpty;

/// ชื่อหน้าที่ผู้ใช้อยู่ตอนนี้ (อัปเดตจาก [FeedbackRouteObserver])
final ValueNotifier<String?> currentRouteName = ValueNotifier<String?>('/');

/// จำว่าผู้ใช้อยู่หน้าไหน เพื่อแนบไปกับข้อความ จะได้รู้ว่าปัญหาอยู่ตรงไหน
class FeedbackRouteObserver extends NavigatorObserver {
  void _set(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name != null) currentRouteName.value = name;
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _set(route);
    // นับเฉพาะตอนเปิดหน้าใหม่ (ตอนกดกลับไม่นับซ้ำ) หน้าแรกนับจาก MainNavigation
    final name = route.settings.name;
    if (name != null && name != '/') countPage(name);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _set(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) => _set(newRoute);
}

/// ประเภทข้อความ (ข้อความภาษาไทยคือค่าที่ส่งเข้าฟอร์ม ต้องตรงกับตัวเลือกในฟอร์ม)
enum FeedbackType {
  suggest('แนะนำเพิ่มเติม', 'Suggest something'),
  improve('ควรปรับปรุง', 'Could be better'),
  problem('แจ้งปัญหา', 'Report a problem');

  final String th;
  final String en;
  const FeedbackType(this.th, this.en);
}

String _formAction() =>
    AppInfo.feedbackFormUrl.replaceFirst(RegExp(r'/viewform.*$'), '/formResponse');

Map<String, String> _fields(String page, FeedbackType type, String message) => {
      if (AppInfo.feedbackPageEntry.isNotEmpty) AppInfo.feedbackPageEntry: page,
      if (AppInfo.feedbackTypeEntry.isNotEmpty) AppInfo.feedbackTypeEntry: type.th,
      if (AppInfo.feedbackMessageEntry.isNotEmpty) AppInfo.feedbackMessageEntry: message,
    };

/// ส่งข้อความเข้า Google Form
/// บนเว็บส่งตรงโดยไม่ต้องออกจากแอป ถ้าส่งไม่ได้จะเปิดฟอร์มที่กรอกไว้ให้แล้ว
Future<bool> sendFeedback(String page, FeedbackType type, String message) async {
  final fields = _fields(page, type, message);
  final canPost = AppInfo.feedbackMessageEntry.isNotEmpty;
  if (canPost && await postForm(_formAction(), fields)) return true;

  final base = Uri.parse(AppInfo.feedbackFormUrl);
  final prefilled = base.replace(queryParameters: {
    ...base.queryParameters,
    'usp': 'pp_url',
    ...fields,
  });
  await launchUrl(prefilled, mode: LaunchMode.externalApplication);
  return false;
}

/// เปิดหน้าต่าง "แนะนำ / ปรับปรุงแอป"
Future<void> openFeedback(
  BuildContext context, {
  Future<bool> Function(String page, FeedbackType type, String message)? onSend,
}) {
  final page = currentRouteName.value ?? ModalRoute.of(context)?.settings.name ?? '/';
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => FeedbackSheet(page: page, onSend: onSend ?? sendFeedback),
  );
}

class FeedbackSheet extends StatefulWidget {
  final String page;
  final Future<bool> Function(String page, FeedbackType type, String message) onSend;

  const FeedbackSheet({super.key, required this.page, required this.onSend});

  @override
  State<FeedbackSheet> createState() => _FeedbackSheetState();
}

class _FeedbackSheetState extends State<FeedbackSheet> {
  final _controller = TextEditingController();
  FeedbackType _type = FeedbackType.suggest;
  bool _sending = false;
  Uint8List? _imageBytes;
  String _imageName = 'screenshot.jpg';

  Future<void> _pickImage() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 80,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() {
      _imageBytes = bytes;
      _imageName = file.name;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _sending = true);
    var message = _controller.text.trim();
    final image = _imageBytes;
    if (image != null) {
      final url = await uploadImage(
        cloudName: AppInfo.cloudinaryCloudName,
        preset: AppInfo.cloudinaryUploadPreset,
        bytes: image,
        filename: _imageName,
      );
      message += url == null ? '\n\n(แนบรูปไม่สำเร็จ)' : '\n\nรูป: $url';
    }
    final sent = await widget.onSend(widget.page, _type, message);
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    if (sent) {
      messenger.showSnackBar(
        SnackBar(content: Text(context.tr('ส่งแล้ว ขอบคุณมากที่ช่วยบอกนะ', 'Sent. Thanks for helping make the app better!'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.tr('แนะนำ / ปรับปรุงแอป', 'Suggestions & feedback'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              context.tr(
                'อยากให้เพิ่มอะไร หรือตรงไหนใช้แล้วงง บอกได้เลย ไม่ต้องใส่ชื่อ',
                "Tell us what to add or what's confusing. No name needed.",
              ),
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final type in FeedbackType.values)
                  ChoiceChip(
                    label: Text(context.tr(type.th, type.en)),
                    selected: _type == type,
                    onSelected: (_) => setState(() => _type = type),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              minLines: 4,
              maxLines: 8,
              textInputAction: TextInputAction.newline,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: context.tr(
                  'เช่น อยากให้มีเครื่องคิดเงินเกษียณ / หน้าภาษีหาปุ่มคำนวณไม่เจอ',
                  'e.g. Add a retirement calculator / I could not find the button on the tax page',
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            if (imageUploadEnabled) ...[
              const SizedBox(height: 12),
              if (_imageBytes == null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: _sending ? null : _pickImage,
                    icon: const Icon(Icons.add_photo_alternate_outlined),
                    label: Text(context.tr('แนบรูปหน้าจอ', 'Attach a screenshot')),
                  ),
                )
              else
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(_imageBytes!, width: 64, height: 64, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(context.tr('แนบรูปแล้ว', 'Screenshot attached'))),
                    IconButton(
                      tooltip: context.tr('เอารูปออก', 'Remove'),
                      onPressed: _sending ? null : () => setState(() => _imageBytes = null),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              const SizedBox(height: 6),
              Text(
                context.tr(
                  'ก่อนแนบ ลองปิดเงินเดือนหรือข้อมูลส่วนตัวในรูปก่อนนะ',
                  'Please hide your salary or personal details before attaching.',
                ),
                style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _controller.text.trim().isEmpty || _sending ? null : _send,
              icon: _sending
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.send_rounded),
              label: Text(context.tr('ส่ง', 'Send')),
            ),
          ],
        ),
      ),
    );
  }
}

/// แถบ "ติชม" ติดขอบขวาของจอ เห็นได้ทุกหน้า (ซ่อนเองถ้ายังไม่มีฟอร์ม)
class FeedbackEdgeTab extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const FeedbackEdgeTab({super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    if (!feedbackEnabled) return const SizedBox.shrink();

    return ValueListenableBuilder<String?>(
      valueListenable: currentRouteName,
      builder: (context, route, _) {
        if (route == '/welcome') return const SizedBox.shrink();
        final scheme = Theme.of(context).colorScheme;

        // ไอคอนเล็ก ๆ แนบขอบขวา ต่ำกว่ากลางจอ ไม่ให้บังปุ่มหรือสวิตช์
        return Align(
          alignment: const Alignment(1, 0.62),
          child: Semantics(
            button: true,
            label: context.tr('แนะนำ / แจ้งปัญหา', 'Send feedback'),
            child: Material(
              color: scheme.primary.withValues(alpha: 0.9),
              elevation: 2,
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
              child: InkWell(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
                onTap: () {
                  final navContext = navigatorKey.currentContext;
                  if (navContext != null) openFeedback(navContext);
                },
                // ไอคอนอย่างเดียวเพื่อนบางคนไม่รู้ว่าคืออะไร จึงใส่คำสั้น ๆ แนวตั้งไว้ใต้ไอคอน
                // ไม่ใช้ Tooltip: แถบนี้อยู่นอก Navigator จึงไม่มี Overlay ให้ Tooltip แสดง (error ทุกหน้า)
                child: ExcludeSemantics(
                  child: Padding(
                      padding: const EdgeInsets.fromLTRB(6, 9, 5, 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.rate_review_outlined, size: 18, color: scheme.onPrimary),
                          const SizedBox(height: 6),
                          RotatedBox(
                            quarterTurns: 3,
                            child: Text(
                              context.tr('ติชม', 'Feedback'),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: scheme.onPrimary,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// ปุ่มเล็ก "ตรงนี้ผิด? บอกเรา" วางท้ายหน้า ซ่อนเองถ้ายังไม่มีฟอร์ม
class FeedbackButton extends StatelessWidget {
  final String? label;

  const FeedbackButton({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    if (!feedbackEnabled) return const SizedBox.shrink();
    return TextButton.icon(
      onPressed: () => openFeedback(context),
      icon: const Icon(Icons.flag_outlined, size: 18),
      label: Text(label ?? context.tr('เจออะไรแปลก ๆ? บอกเรา', 'Something off? Tell us')),
    );
  }
}
