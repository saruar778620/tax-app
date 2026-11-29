import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/document_item_model.dart';
import '../widgets/documents_bottom_sheets.dart';

class DocumentsController extends GetxController {
  int selectedTabIndex = 0; // 0 = My Documents, 1 = IRS Forms

  List<DocumentItemModel> documents = [
    const DocumentItemModel(
      id: '1',
      title: 'Salary_Certificate.pdf',
      timestamp: '12:01 AM • May 10, 2024',
      isIrsForm: false,
    ),
    const DocumentItemModel(
      id: '2',
      title: 'Salary_Certificate.pdf',
      timestamp: '12:01 AM • May 10, 2024',
      isIrsForm: false,
    ),
    const DocumentItemModel(
      id: '3',
      title: 'Salary_Certificate.pdf',
      timestamp: '12:01 AM • May 10, 2024',
      isIrsForm: false,
    ),
  ];

  List<DocumentItemModel> get filteredDocuments {
    final showIrs = selectedTabIndex == 1;
    return documents.where((doc) => doc.isIrsForm == showIrs).toList();
  }

  void selectTab(int index) {
    if (selectedTabIndex == index) return;
    selectedTabIndex = index;
    update();
  }

  void uploadSampleDocument() {
    final isIrs = selectedTabIndex == 1;
    documents = [
      ...documents,
      DocumentItemModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: isIrs ? 'Form_1040.pdf' : 'Salary_Certificate.pdf',
        timestamp: '12:01 AM • May 10, 2024',
        isIrsForm: isIrs,
      ),
    ];
    update();
    AppSnackbar.showSuccess(
      title: 'Documents',
      message: 'Document uploaded successfully.',
    );
  }

  void sendFax() {
    Get.toNamed(AppRoutes.sendFax);
  }

  void openDocumentMenu(DocumentItemModel doc) {
    openDeleteSheet(doc);
  }

  void openUploadSheet() {
    Get.bottomSheet(
      UploadDocumentSheet(
        onUpload: () {
          Get.back();
          uploadSampleDocument();
          openUploadSuccessSheet();
        },
      ),
      isScrollControlled: true,
    );
  }

  void openUploadSuccessSheet() {
    Get.bottomSheet(
      DocumentsStatusSheet(
        imageAsset: AppAssets.uploadSuccess3d,
        title: 'Upload Successful!',
        subtitle: 'Your Document has been uploaded successfully',
        primaryLabel: 'Upload Another',
        onPrimaryTap: () {
          Get.back();
          openUploadSheet();
        },
      ),
    );
  }

  void openDeleteSheet(DocumentItemModel doc) {
    Get.bottomSheet(
      DocumentsStatusSheet(
        imageAsset: AppAssets.delete3dIcon,
        title: 'Delete Documents',
        subtitle:
            'Are you sure you want to delete this document? This action cannot be undone.',
        primaryLabel: 'Delete',
        onPrimaryTap: () {
          documents = documents.where((e) => e.id != doc.id).toList();
          update();
          Get.back();
          AppSnackbar.showError(
            title: 'Deleted',
            message: '${doc.title} removed.',
          );
        },
      ),
    );
  }
}
