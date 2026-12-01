import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../models/document_category_model.dart';
import '../models/document_item_model.dart';
import '../services/documents_service.dart';
import '../widgets/document_actions_sheet.dart';
import '../widgets/documents_bottom_sheets.dart';
import '../widgets/documents_status_sheet.dart';

mixin DocumentsApiActionsMixin on GetxController {
  DocumentsService get service;
  String? get activeCategory;
  Future<void> reloadDocuments();
  Future<void> reloadCategories();
  Future<void> uploadPickedDocument(String category);
  Future<void> replacePickedFile(String id);
  List<DocumentCategoryModel> get availableCategories;

  Future<void> openDocument(DocumentItemModel document) async {
    try {
      await service.getDocument(document.id);
      final response = await service.getFileUrl(document.id);
      final data = _map(response.data);
      final url = (data['url'] ?? _map(data['file'])['url'])?.toString();
      if (url == null ||
          !await launchUrl(
            Uri.parse(url),
            mode: LaunchMode.externalApplication,
          )) {
        _showError('Could not open this document.');
      }
    } catch (error) {
      _showError(_message(error));
    }
  }

  void confirmDelete(DocumentItemModel document) {
    Get.bottomSheet(
      DocumentsStatusSheet(
        imageAsset: AppAssets.delete3dIcon,
        title: 'Delete Document?',
        subtitle: 'This action cannot be undone.',
        primaryLabel: 'Delete',
        onPrimaryTap: () => _delete(document),
      ),
    );
  }

  Future<void> _delete(DocumentItemModel document) async {
    try {
      await service.deleteDocument(document.id);
      Get.back();
      await reloadDocuments();
      await reloadCategories();
      AppSnackbar.showSuccess(
        title: 'Deleted',
        message: '${document.title} removed.',
      );
    } catch (error) {
      _showError(_message(error));
    }
  }

  void showUploadSheet() {
    Get.bottomSheet(
      UploadDocumentSheet(
        onUpload: () => uploadPickedDocument(activeCategory ?? 'other'),
      ),
      isScrollControlled: true,
    );
  }

  void showDocumentActions(DocumentItemModel document) {
    Get.bottomSheet(
      DocumentActionsSheet(
        onOpen: () {
          Get.back();
          openDocument(document);
        },
        onReplace: () {
          Get.back();
          replacePickedFile(document.id);
        },
        onRename: () {
          Get.back();
          renameDocument(document);
        },
        onDelete: () {
          Get.back();
          confirmDelete(document);
        },
      ),
    );
  }

  Future<void> renameDocument(DocumentItemModel document) async {
    final nameController = TextEditingController(text: document.title);
    var category = document.category;
    Get.dialog(
      StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit document'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Document name'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: availableCategories.any((item) => item.key == category)
                    ? category
                    : null,
                decoration: const InputDecoration(labelText: 'Category'),
                items: availableCategories
                    .map((item) => DropdownMenuItem(
                          value: item.key,
                          child: Text(item.name),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => category = value);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: Get.back, child: const Text('Cancel')),
            TextButton(
              onPressed: () => _updateDocument(
                document,
                nameController.text,
                category,
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateDocument(
    DocumentItemModel document,
    String name,
    String category,
  ) async {
    try {
      await service.updateDocument(
        document.id,
        name: name,
        category: category,
      );
      Get.back();
      await reloadDocuments();
      await reloadCategories();
    } catch (error) {
      _showError(_message(error));
    }
  }

  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};

  String _message(Object error) =>
      error is ApiException ? error.message : error.toString();

  void _showError(String message) {
    AppSnackbar.showError(title: 'Documents', message: message);
  }
}
