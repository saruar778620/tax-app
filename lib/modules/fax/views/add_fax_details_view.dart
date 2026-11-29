import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/fax_controller.dart';

class AddFaxDetailsView extends StatefulWidget {
  const AddFaxDetailsView({super.key});

  @override
  State<AddFaxDetailsView> createState() => _AddFaxDetailsViewState();
}

class _AddFaxDetailsViewState extends State<AddFaxDetailsView> {
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _noteController = TextEditingController();
  late final FaxController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<FaxController>();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Get.back(),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text('Add Fax Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _label('Recipient Name', required: true),
                  const SizedBox(height: 6),
                  TextField(controller: _nameController, decoration: _dec('e.g. IRS Tax Center')),
                  const SizedBox(height: 16),
                  _label('Fax Number', required: true),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _numberController,
                    keyboardType: TextInputType.phone,
                    decoration: _dec('e.g. 1-855-215-1627'),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: const Color(0xFFDFF2F9), borderRadius: BorderRadius.circular(14)),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info, size: 18, color: AppColors.cyan),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Make sure the fax number is correct. You can add a note (optional) if needed.',
                            style: TextStyle(fontSize: 12, height: 1.4, color: AppColors.ink),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _label('Additional Note (Optional)'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _noteController,
                    maxLines: 3,
                    decoration: _dec('e.g. For tax return processing...', radius: 18),
                  ),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _controller.submitFaxDetails(
                        name: _nameController.text,
                        number: _numberController.text,
                        note: _noteController.text,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('Send FAX  →', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text, {bool required = false}) => Row(
        children: [
          Text(text, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.ink)),
          if (required) const Text(' *', style: TextStyle(fontSize: 12.5, color: AppColors.error)),
        ],
      );

  InputDecoration _dec(String hint, {double radius = 999}) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none),
      );
}
