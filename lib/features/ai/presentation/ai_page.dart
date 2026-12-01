import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../core/storage/app_storage.dart';

/// คำถามแนะนำตามหน้าที่ผู้ใช้เปิดมา
const Map<String, List<String>> _topicSuggestions = {
  'general': [
    'เงินเดือนควรแบ่งยังไง?',
    'ภาษีเงินเดือนคิดยังไง?',
    'ควรเริ่มลงทุนเมื่อไหร่?',
    'เตรียมต่อรองเงินเดือนยังไง?',
  ],
  'salary': [
    'เงินเดือนแรกควรแบ่งยังไง?',
    'ควรเข้ากองทุนสำรองเลี้ยงชีพไหม?',
    'อ่านสลิปเงินเดือนยังไง?',
    'ต่อรองเงินเดือนยังไงดี?',
  ],
  'tax': [
    'เงินเดือนเท่าไรถึงต้องเสียภาษี?',
    'ลดหย่อนภาษีอะไรได้บ้าง?',
    'ยื่นภาษีออนไลน์ทำยังไง?',
    '50 ทวิ คืออะไร?',
  ],
  'labor': [
    'ถูกเลิกจ้างได้ค่าชดเชยเท่าไร?',
    'บริษัทบังคับทำ OT ได้ไหม?',
    'ทดลองงานไม่ผ่านต้องทำยังไง?',
    'ลาป่วยต้องใช้ใบรับรองแพทย์ไหม?',
  ],
  'email': [
    'ช่วยเขียนอีเมลลาป่วย',
    'เขียนอีเมลขอเลื่อนส่งงาน',
    'ตอบอีเมลหัวหน้าแบบสุภาพ',
    'ลงท้ายอีเมลภาษาอังกฤษยังไง?',
  ],
  'interview': [
    'คำถามสัมภาษณ์ยอดฮิตมีอะไรบ้าง?',
    'ช่วยฝึกตอบ "แนะนำตัวเอง"',
    'ตอบเรื่องจุดอ่อนยังไงดี?',
    'ควรถามอะไรกลับผู้สัมภาษณ์?',
  ],
};

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final TextEditingController messageController =
      TextEditingController();
  final ScrollController scrollController = ScrollController();

  bool isLoading = false;

  /// เริ่มได้รับคำตอบแบบ streaming แล้ว (ซ่อน "กำลังคิด...")
  bool isStreaming = false;

  String topic = 'general';
  bool _readArguments = false;

  final List<_ChatMessage> messages = [
    const _ChatMessage(
      text:
          'สวัสดีค่ะ 👋\n'
          'ฉันคือ Jobber AI ผู้ช่วยเรื่องเงินเดือน ภาษี การเงิน '
          'การลงทุน และการทำงาน\n\n'
          'มีอะไรให้ช่วยถามได้เลยค่ะ 😊',
      isUser: false,
    ),
  ];

  List<String> get suggestions =>
      _topicSuggestions[topic] ?? _topicSuggestions['general']!;

  // Backend ของ Jobber AI
  // - รันบนมือถือจริง: flutter run --dart-define=API_URL=http://<IP เครื่องคอม>:3000/api/chat
  // - Android emulator ใช้ 10.0.2.2 แทน localhost ของเครื่องคอม
  static const String _apiUrlOverride =
      String.fromEnvironment('API_URL');

  static String get apiUrl {
    if (_apiUrlOverride.isNotEmpty) {
      return _apiUrlOverride;
    }

    if (!kIsWeb &&
        defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000/api/chat';
    }

    return 'http://127.0.0.1:3000/api/chat';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_readArguments) return;
    _readArguments = true;

    // เปิดจากหน้าอื่น: {'topic': 'tax', 'message': 'ข้อความตั้งต้น'}
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map) {
      final argTopic = arguments['topic'];
      if (argTopic is String && _topicSuggestions.containsKey(argTopic)) {
        topic = argTopic;
      }

      final message = arguments['message'];
      if (message is String && message.isNotEmpty) {
        messageController.text = message;
      }
    }
  }

  Map<String, dynamic>? get _profilePayload {
    final profile = AppStorage.profile.value;
    if (profile == null) return null;

    return {
      'status': profile.status.label,
      'monthlySalary': profile.monthlySalary,
      'hasStudentLoan': profile.hasStudentLoan,
    };
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.jumpTo(
          scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  void _addReply(String text) {
    setState(() {
      messages.add(_ChatMessage(text: text, isUser: false));
      isLoading = false;
      isStreaming = false;
    });
    _scrollToBottom();
  }

  String? _errorFrom(String body) {
    try {
      final data = jsonDecode(body) as Map<String, dynamic>;
      return data['error']?.toString();
    } catch (_) {
      return null;
    }
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();

    if (text.isEmpty || isLoading) {
      return;
    }

    // บทสนทนาก่อนหน้า (ไม่รวมข้อความต้อนรับ)
    final history = [
      for (final m in messages.skip(1))
        {
          'role': m.isUser ? 'user' : 'assistant',
          'content': m.text,
        },
    ];

    setState(() {
      messages.add(_ChatMessage(text: text, isUser: true));
      isLoading = true;
      isStreaming = false;
    });
    messageController.clear();
    _scrollToBottom();

    final client = http.Client();

    try {
      final request = http.Request('POST', Uri.parse(apiUrl))
        ..headers['Content-Type'] = 'application/json'
        ..headers['Accept'] = 'text/event-stream'
        ..body = jsonEncode({
          'message': text,
          'history': history,
          'profile': _profilePayload,
          'stream': true,
        });

      final response = await client
          .send(request)
          .timeout(const Duration(seconds: 90));

      if (!mounted) return;

      final contentType = response.headers['content-type'] ?? '';

      if (response.statusCode != 200) {
        final body = await response.stream.bytesToString();
        if (!mounted) return;
        _addReply(
          _errorFrom(body) ??
              'ขออภัยค่ะ 😥\nJobber AI ไม่สามารถตอบคำถามได้ในขณะนี้',
        );
        return;
      }

      // backend รุ่นเก่าที่ไม่รองรับ streaming: ตอบเป็น JSON ทีเดียว
      if (!contentType.contains('text/event-stream')) {
        final body = await response.stream.bytesToString();
        if (!mounted) return;
        final data = jsonDecode(body) as Map<String, dynamic>;
        _addReply(
          data['reply']?.toString() ?? 'ไม่พบคำตอบจาก Jobber AI ค่ะ',
        );
        return;
      }

      // streaming: เพิ่มข้อความว่าง แล้วเติมทีละส่วน
      final buffer = StringBuffer();

      setState(() {
        messages.add(const _ChatMessage(text: '', isUser: false));
        isStreaming = true;
      });

      await for (final line in response.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter())) {
        if (!line.startsWith('data:')) continue;

        final data = line.substring(5).trim();
        if (data == '[DONE]') break;

        final json = jsonDecode(data) as Map<String, dynamic>;
        final delta = json['delta'];

        if (delta is String && delta.isNotEmpty && mounted) {
          buffer.write(delta);
          setState(() {
            messages[messages.length - 1] = _ChatMessage(
              text: buffer.toString(),
              isUser: false,
            );
          });
          _scrollToBottom();
        }
      }

      if (!mounted) return;

      setState(() {
        if (buffer.isEmpty) {
          messages[messages.length - 1] = const _ChatMessage(
            text: 'ไม่พบคำตอบจาก Jobber AI ค่ะ',
            isUser: false,
          );
        }
        isLoading = false;
        isStreaming = false;
      });
    } catch (error) {
      debugPrint('AI API Error: $error');

      if (!mounted) return;

      // ถ้า stream ขาดกลางทาง ให้เก็บข้อความที่ได้ไว้
      if (isStreaming) {
        setState(() {
          isLoading = false;
          isStreaming = false;
        });
        return;
      }

      _addReply(
        'ไม่สามารถเชื่อมต่อ Jobber AI ได้ค่ะ 😥\n\n'
        'กรุณาตรวจสอบว่า Backend กำลังทำงานอยู่',
      );
    } finally {
      client.close();
    }
  }

  void useSuggestion(String text) {
    if (isLoading) {
      return;
    }

    messageController.text = text;
    sendMessage();
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobber AI'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length +
                  (isLoading && !isStreaming ? 1 : 0),
              itemBuilder: (context, index) {
                if (isLoading &&
                    !isStreaming &&
                    index == messages.length) {
                  return _buildLoadingMessage();
                }

                return _buildMessage(messages[index]);
              },
            ),
          ),

          _buildSuggestions(),

          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildMessage(_ChatMessage message) {
    return Align(
      alignment: message.isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 340,
        ),
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: message.isUser
              ? Theme.of(context)
                  .colorScheme
                  .primaryContainer
              : Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            if (!message.isUser)
              const Padding(
                padding: EdgeInsets.only(
                  bottom: 6,
                ),
                child: Text(
                  '🤖 Jobber AI',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            Text(
              message.text.isEmpty ? '…' : message.text,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMessage() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Jobber AI กำลังคิด...',
              style: TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestions() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(
              right: 8,
            ),
            child: ActionChip(
              label: Text(suggestions[index]),
              onPressed: isLoading
                  ? null
                  : () {
                      useSuggestion(
                        suggestions[index],
                      );
                    },
            ),
          );
        },
      ),
    );
  }

  Widget _buildInput() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: messageController,
                enabled: !isLoading,
                textInputAction:
                    TextInputAction.send,
                onSubmitted: (_) {
                  sendMessage();
                },
                decoration:
                    const InputDecoration(
                  hintText: 'ถาม Jobber AI...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed:
                  isLoading ? null : sendMessage,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({
    required this.text,
    required this.isUser,
  });
}
