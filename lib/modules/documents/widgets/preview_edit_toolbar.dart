import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class PreviewEditToolbar extends StatelessWidget {
  const PreviewEditToolbar({
    super.key,
    required this.isEnabled,
    required this.isTextEditing,
    required this.isHighlighting,
    required this.onText,
    required this.onHighlight,
    required this.onSign,
    required this.onMore,
  });

  final bool isEnabled;
  final bool isTextEditing;
  final bool isHighlighting;
  final VoidCallback onText;
  final VoidCallback onHighlight;
  final VoidCallback onSign;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(Icons.text_fields, 'Text', onText, active: isTextEditing),
          _item(
            Icons.highlight,
            'Highlight',
            onHighlight,
            active: isHighlighting,
          ),
          _item(Icons.draw_outlined, 'Sign', onSign),
          _item(Icons.more_horiz, 'More', onMore),
        ],
      ),
    );
  }

  Widget _item(
    IconData icon,
    String label,
    VoidCallback onTap, {
    bool active = false,
  }) {
    final color = isEnabled ? AppColors.ink : AppColors.lightGrey;
    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: active ? AppColors.cyan : const Color(0xFFF3F6F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: active ? AppColors.white : color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? AppColors.cyan : color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
