import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/app_snackbar.dart';
import '../controllers/irs_forms_controller.dart';
import '../models/irs_form_model.dart';
import '../widgets/irs_form_detail_content.dart';

class IrsFormDetailsView extends StatelessWidget {
  const IrsFormDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final formId = Get.arguments?.toString() ?? '';
    return GetBuilder<IrsFormsController>(
      initState: (_) {
        if (formId.isNotEmpty) Get.find<IrsFormsController>().loadForm(formId);
      },
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
            ),
            SafeArea(
              child: _body(controller, formId),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(IrsFormsController controller, String formId) {
    if (controller.isDetailLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.detailError != null) {
      return _errorState(controller, formId);
    }
    final form = controller.currentForm;
    if (form == null) {
      return const Center(child: Text('Form details are not available.'));
    }
    return IrsFormDetailContent(
      form: form,
      saveCategory: controller.saveCategory,
      isSaving: controller.isSaving,
      isSaved: controller.isSaved(form),
      onSaveCategoryChanged: controller.setSaveCategory,
      onSave: controller.saveCurrentForm,
      onPreview: form.fileUrl == null ? null : () => _openFile(form),
    );
  }

  Widget _errorState(IrsFormsController controller, String id) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(controller.detailError!, textAlign: TextAlign.center),
          TextButton(
            onPressed: () => controller.loadForm(id),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Future<void> _openFile(IrsFormModel form) async {
    final url = form.fileUrl;
    if (url == null ||
        !await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        )) {
      AppSnackbar.showError(
        title: 'IRS Forms',
        message: 'Could not open the form file.',
      );
    }
  }
}
