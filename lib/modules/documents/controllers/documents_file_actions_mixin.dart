import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/documents_service.dart';
import '../widgets/documents_status_sheet.dart';

mixin DocumentsFileActionsMixin on GetxController {
  DocumentsService get service;
  String? get activeCategory;
  Future<void> reloadDocuments();
  Future<void> reloadCategories();

  Future<void> uploadPickedDocument(String category) async {
    final file = await _pickFile();
    if (file == null) return;
    final size = file.lengthSync() ?? await file.length();
    if (size == null || !_isValidSize(size)) return;
    final bytes = await file.readAsBytes();
    try {
      await service.uploadDocument(
        bytes: bytes,
        filename: file.name,
        category: category,
      );
      Get.back();
      await reloadDocuments();
      await reloadCategories();
      Get.bottomSheet(
        DocumentsStatusSheet(
          imageAsset: AppAssets.uploadSuccess3d,
          title: 'Upload Successful!',
          subtitle: 'Your document has been uploaded successfully.',
          primaryLabel: 'Done',
          onPrimaryTap: Get.back,
        ),
      );
    } catch (error) {
      _showError(_message(error));
    }
  }

  Future<void> replacePickedFile(String id) async {
    final file = await _pickFile();
    if (file == null) return;
    final size = file.lengthSync() ?? await file.length();
    if (size == null || !_isValidSize(size)) return;
    final bytes = await file.readAsBytes();
    try {
      await service.replaceFile(
        id: id,
        bytes: bytes,
        filename: file.name,
      );
      await reloadDocuments();
      AppSnackbar.showSuccess(title: 'Document', message: 'File replaced.');
    } catch (error) {
      _showError(_message(error));
    }
  }

  Future<PlatformFile?> _pickFile() {
    return FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
  }

  bool _isValidSize(int size) {
    if (size <= 25 * 1024 * 1024) return true;
    _showError('File must be 25 MB or smaller.');
    return false;
  }

  String _message(Object error) =>
      error is ApiException ? error.message : error.toString();

  void _showError(String message) {
    AppSnackbar.showError(title: 'Documents', message: message);
  }
}
