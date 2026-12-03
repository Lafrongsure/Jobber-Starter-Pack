import 'package:flutter/material.dart';

import '../../core/i18n/app_language.dart';
import '../../core/storage/app_storage.dart';
import '../../core/theme/app_palette.dart';

/// แถววงกลมสีให้เลือกชุดสีของแอป เปลี่ยนทั้งแอปทันที
class PalettePicker extends StatelessWidget {
  const PalettePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppPalette>(
      valueListenable: AppStorage.palette,
      builder: (context, current, _) {
        return Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            for (final palette in AppPalette.values)
              Semantics(
                button: true,
                selected: palette == current,
                label: context.tr(palette.label, palette.labelEn),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => AppStorage.savePalette(palette),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Color(palette.seed),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: palette == current
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: palette == current
                            ? const Icon(Icons.check, color: Colors.white)
                            : null,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.tr(palette.label, palette.labelEn),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
