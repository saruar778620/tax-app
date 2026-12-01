import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class DocumentActionsSheet extends StatelessWidget {
  const DocumentActionsSheet({
    super.key,
    required this.onOpen,
    required this.onReplace,
    required this.onRename,
    required this.onDelete,
  });

  final VoidCallback onOpen;
  final VoidCallback onReplace;
  final VoidCallback onRename;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _action(Icons.open_in_new, 'Open document', onOpen),
            _action(Icons.drive_file_rename_outline, 'Rename or move', onRename),
            _action(Icons.upload_file, 'Replace file', onReplace),
            _action(Icons.delete_outline, 'Delete document', onDelete),
          ],
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label, style: const TextStyle(color: AppColors.ink)),
      onTap: onTap,
    );
  }
}
