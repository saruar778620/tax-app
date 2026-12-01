import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class PdfEditorToolbar extends StatelessWidget {
  const PdfEditorToolbar({
    super.key,
    required this.isEnabled,
    required this.isHighlighting,
    required this.isTextEditing,
    required this.canUndo,
    required this.onText,
    required this.onHighlight,
    required this.onSign,
    required this.onUndo,
    required this.onShare,
  });

  final bool isEnabled;
  final bool isHighlighting;
  final bool isTextEditing;
  final bool canUndo;
  final VoidCallback onText;
  final VoidCallback onHighlight;
  final VoidCallback onSign;
  final VoidCallback onUndo;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _tool(
            Icons.text_fields,
            'Text',
            onText,
            active: isTextEditing,
            enabled: isEnabled,
          ),
          _tool(
            Icons.highlight,
            'Highlight',
            onHighlight,
            active: isHighlighting,
            enabled: isEnabled,
          ),
          _tool(Icons.draw_outlined, 'Sign', onSign, enabled: isEnabled),
          _tool(Icons.undo, 'Undo', onUndo, enabled: isEnabled && canUndo),
          _tool(Icons.share_outlined, 'Share', onShare, enabled: isEnabled),
        ],
      ),
    );
  }

  Widget _tool(
    IconData icon,
    String label,
    VoidCallback onTap, {
    bool active = false,
    bool enabled = true,
  }) {
    final color = enabled ? AppColors.ink : AppColors.lightGrey;
    return InkWell(
      onTap: enabled ? onTap : null,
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
                fontSize: 10,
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
