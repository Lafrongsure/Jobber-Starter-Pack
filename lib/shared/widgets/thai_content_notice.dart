import 'package:flutter/material.dart';

import '../../core/i18n/app_language.dart';

/// ครอบเนื้อหาหน้าที่ยังเป็นภาษาไทย: ในโหมดอังกฤษจะมีแถบบอกด้านบน
class ThaiContentNotice extends StatelessWidget {
  final Widget child;

  const ThaiContentNotice({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!context.isEnglish) return child;

    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Material(
          color: scheme.secondaryContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.translate, size: 18, color: scheme.onSecondaryContainer),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'The detailed content on this page is in Thai, as it follows Thai law and practice.',
                    style: TextStyle(fontSize: 13, color: scheme.onSecondaryContainer),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
