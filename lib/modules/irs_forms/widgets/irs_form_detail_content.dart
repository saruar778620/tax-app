import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/irs_form_model.dart';

class IrsFormDetailContent extends StatelessWidget {
  const IrsFormDetailContent({
    super.key,
    required this.form,
    required this.saveCategory,
    required this.isSaving,
    required this.isSaved,
    required this.onSaveCategoryChanged,
    required this.onSave,
    required this.onPreview,
  });

  final IrsFormModel form;
  final String saveCategory;
  final bool isSaving;
  final bool isSaved;
  final ValueChanged<String> onSaveCategoryChanged;
  final VoidCallback onSave;
  final VoidCallback? onPreview;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: Navigator.of(context).maybePop,
              icon: const Icon(Icons.arrow_back, color: AppColors.ink),
            ),
            Expanded(
              child: Text(
                form.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _formPreview(),
        const SizedBox(height: 18),
        Text(
          form.title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        if (form.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            form.description,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: AppColors.grey,
            ),
          ),
        ],
        const SizedBox(height: 16),
        _metadata(),
        const SizedBox(height: 18),
        DropdownButtonFormField<String>(
          value: saveCategory,
          decoration: const InputDecoration(
            labelText: 'Save to document category',
            filled: true,
            fillColor: AppColors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'income', child: Text('Income')),
            DropdownMenuItem(value: 'tax_returns', child: Text('Tax Returns')),
            DropdownMenuItem(value: 'receipts', child: Text('Receipts')),
            DropdownMenuItem(value: 'business', child: Text('Business')),
            DropdownMenuItem(value: 'other', child: Text('Other')),
          ],
          onChanged: (value) {
            if (value != null) onSaveCategoryChanged(value);
          },
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPreview,
                icon: const Icon(Icons.visibility_outlined),
                label: const Text('Preview'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: isSaving || isSaved ? null : onSave,
                icon: const Icon(Icons.save_alt),
                label: Text(isSaved ? 'Saved' : 'Save to Documents'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _formPreview() {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE7EFF4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Container(
          width: 190,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                form.number,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
              ),
              Text(
                form.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 9, color: AppColors.grey),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < 4; i++) ...[
                Container(height: 4, color: const Color(0xFFE6ECF1)),
                const SizedBox(height: 7),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _metadata() {
    final details = [
      ('Revision', form.revision.isEmpty ? '—' : form.revision),
      ('Pages', form.pages?.toString() ?? '—'),
      ('Size', form.fileSize.isEmpty ? '—' : form.fileSize),
    ];
    return Row(
      children: [
        for (var index = 0; index < details.length; index++) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(details[index].$1, style: const TextStyle(fontSize: 10)),
                  const SizedBox(height: 3),
                  Text(
                    details[index].$2,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
