import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../../documents/controllers/documents_controller.dart';
import '../models/irs_form_model.dart';
import '../services/irs_forms_service.dart';

class IrsFormsController extends GetxController {
  final IrsFormsService service = Get.find<IrsFormsService>();

  static const categories = ['popular', 'individual', 'business', 'payments'];
  List<IrsFormModel> forms = [];
  IrsFormModel? currentForm;
  String selectedCategory = 'popular';
  String saveCategory = 'other';
  String searchQuery = '';
  bool isLoading = false;
  bool isDetailLoading = false;
  bool isSaving = false;
  String? errorMessage;
  String? detailError;
  final Set<String> savedFormIds = {};

  @override
  void onInit() {
    super.onInit();
    fetchForms();
  }

  Future<void> fetchForms({String? search}) async {
    searchQuery = search ?? '';
    isLoading = true;
    errorMessage = null;
    update();
    try {
      final response = await service.getForms(
        category: selectedCategory,
        search: searchQuery,
      );
      forms = _readList(response.data)
          .whereType<Map>()
          .map((item) => IrsFormModel.fromJson(Map<String, dynamic>.from(item)))
          .where((form) => form.id.isNotEmpty)
          .toList();
    } catch (error) {
      errorMessage = _message(error);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> selectCategory(String category) async {
    if (selectedCategory == category) return;
    selectedCategory = category;
    await fetchForms(search: searchQuery);
  }

  Future<void> loadForm(String id) async {
    isDetailLoading = true;
    detailError = null;
    currentForm = null;
    update();
    try {
      final response = await service.getForm(id);
      final data = _map(response.data);
      final formData = data['form'] is Map ? _map(data['form']) : data;
      currentForm = IrsFormModel.fromJson(formData);
    } catch (error) {
      detailError = _message(error);
    } finally {
      isDetailLoading = false;
      update();
    }
  }

  Future<void> saveCurrentForm() async {
    final form = currentForm;
    if (form == null || isSaving) return;
    isSaving = true;
    update();
    try {
      await service.saveForm(form.id, category: saveCategory);
      savedFormIds.add(form.id);
      AppSnackbar.showSuccess(
        title: 'IRS Forms',
        message: '${form.title} saved to My Documents.',
      );
      if (Get.isRegistered<DocumentsController>()) {
        final documents = Get.find<DocumentsController>();
        await documents.fetchDocuments();
        await documents.fetchCategories();
      }
    } catch (error) {
      AppSnackbar.showError(title: 'IRS Forms', message: _message(error));
    } finally {
      isSaving = false;
      update();
    }
  }

  bool isSaved(IrsFormModel form) =>
      form.isSaved || savedFormIds.contains(form.id);

  void setSaveCategory(String value) {
    saveCategory = value;
    update();
  }

  void openDetails(IrsFormModel form) {
    currentForm = form;
    Get.toNamed(AppRoutes.irsFormDetails, arguments: form.id);
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['forms'] ?? data['items'];
      if (items is List) return items;
    }
    return [];
  }

  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};

  String _message(Object error) =>
      error is ApiException ? error.message : error.toString();
}
