import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final TextEditingController messageController =
      TextEditingController();

  bool isLoading = false;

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

  final List<String> suggestions = [
    'เงินเดือนควรแบ่งยังไง?',
    'ภาษีเงินเดือนคิดยังไง?',
    'ควรเริ่มลงทุนเมื่อไหร่?',
    'เตรียมต่อรองเงินเดือนยังไง?',
  ];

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

  Future<void> sendMessage() async {
    final text = messageController.text.trim();

    if (text.isEmpty || isLoading) {
      return;
    }

    // แสดงข้อความของผู้ใช้ก่อน
    setState(() {
      messages.add(
        _ChatMessage(
          text: text,
          isUser: true,
        ),
      );

      isLoading = true;
    });

    messageController.clear();

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'message': text,
          // ส่งบทสนทนาก่อนหน้าไปด้วย ให้ AI เข้าใจบริบท
          // (ไม่รวมข้อความต้อนรับ และข้อความล่าสุดที่เพิ่งส่ง)
          'history': [
            for (final m in messages.skip(1).take(messages.length - 2))
              {
                'role': m.isUser ? 'user' : 'assistant',
                'content': m.text,
              },
          ],
        }),
      );

      if (!mounted) {
        return;
      }

      if (response.statusCode == 200) {
        final data =
            jsonDecode(response.body) as Map<String, dynamic>;

        final reply = data['reply']?.toString();

        setState(() {
          messages.add(
            _ChatMessage(
              text: reply ?? 'ไม่พบคำตอบจาก Jobber AI ค่ะ',
              isUser: false,
            ),
          );

          isLoading = false;
        });
      } else {
        // ใช้ข้อความ error จาก backend ถ้ามี (เช่น ถามถี่เกินไป)
        String? serverError;
        try {
          final data =
              jsonDecode(response.body) as Map<String, dynamic>;
          serverError = data['error']?.toString();
        } catch (_) {
          serverError = null;
        }

        setState(() {
          messages.add(
            _ChatMessage(
              text: serverError ??
                  'ขออภัยค่ะ 😥\n'
                      'Jobber AI ไม่สามารถตอบคำถามได้ในขณะนี้',
              isUser: false,
            ),
          );

          isLoading = false;
        });
      }
    } catch (error) {
      debugPrint('AI API Error: $error');

      if (!mounted) {
        return;
      }

      setState(() {
        messages.add(
          const _ChatMessage(
            text:
                'ไม่สามารถเชื่อมต่อ Jobber AI ได้ค่ะ 😥\n\n'
                'กรุณาตรวจสอบว่า Backend กำลังทำงานอยู่ '
                'ที่ port 3000',
            isUser: false,
          ),
        );

        isLoading = false;
      });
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Assistant'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length +
                  (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (isLoading &&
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
              message.text,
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
