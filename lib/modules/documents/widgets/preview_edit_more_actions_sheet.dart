import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';

class PreviewEditMoreActionsSheet extends StatelessWidget {
  const PreviewEditMoreActionsSheet({
    super.key,
    required this.onUndo,
    required this.canUndo,
    required this.onShare,
    required this.onSaveCopy,
    required this.onRestore,
  });

  final VoidCallback onUndo;
  final bool canUndo;
  final VoidCallback onShare;
  final VoidCallback onSaveCopy;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            const SizedBox(height: 12),
            _action(Icons.undo, 'Undo last change', onUndo, enabled: canUndo),
            _action(Icons.share_outlined, 'Share PDF', onShare),
            _action(Icons.copy_outlined, 'Save a copy', onSaveCopy),
            _action(Icons.restore, 'Restore original', onRestore),
          ],
        ),
      ),
    );
  }

  Widget _action(
    IconData icon,
    String label,
    VoidCallback action, {
    bool enabled = true,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.ink),
      title: Text(label, style: const TextStyle(color: AppColors.ink)),
      enabled: enabled,
      onTap: enabled
          ? () {
              Get.back();
              action();
            }
          : null,
    );
  }
}
