import 'package:get/get.dart';

import '../models/document_category_model.dart';
import '../models/document_item_model.dart';
import '../services/documents_service.dart';
import 'documents_api_actions_mixin.dart';
import 'documents_file_actions_mixin.dart';

class DocumentsController extends GetxController
    with DocumentsApiActionsMixin, DocumentsFileActionsMixin {
  @override
  final DocumentsService service = Get.find<DocumentsService>();

  int selectedTabIndex = 0;
  bool isLoading = false;
  bool isCategoriesLoading = false;
  String? errorMessage;
  String? categoriesError;
  String? selectedCategory;
  String searchQuery = '';
  List<DocumentItemModel> documents = [];
  List<DocumentCategoryModel> categories = [];

  @override
  List<DocumentCategoryModel> get availableCategories => categories;

  List<DocumentItemModel> get filteredDocuments =>
      selectedTabIndex == 0 ? documents : [];

  @override
  String? get activeCategory => selectedCategory;

  @override
  Future<void> reloadDocuments() =>
      fetchDocuments(category: selectedCategory, search: searchQuery);

  @override
  Future<void> reloadCategories() => fetchCategories();

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchDocuments();
  }

  Future<void> fetchCategories() async {
    isCategoriesLoading = true;
    categoriesError = null;
    update();
    try {
      final response = await service.getCategories();
      categories = _readList(response.data)
          .whereType<Map>()
          .map((item) => DocumentCategoryModel.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .toList();
    } catch (error) {
      categoriesError = error.toString();
    } finally {
      isCategoriesLoading = false;
      update();
    }
  }

  Future<void> fetchDocuments({String? category, String? search}) async {
    selectedCategory = category;
    searchQuery = search ?? '';
    isLoading = true;
    errorMessage = null;
    update();
    try {
      final response = await service.getDocuments(
        category: category,
        search: search,
      );
      documents = _readList(response.data)
          .whereType<Map>()
          .map((item) => DocumentItemModel.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['documents'] ?? data['categories'];
      if (items is List) return items;
    }
    return [];
  }

  void selectTab(int index) {
    if (selectedTabIndex == index) return;
    selectedTabIndex = index;
    if (index == 0) fetchDocuments();
    update();
  }

  void selectCategory(String category) => fetchDocuments(category: category);
  void sendFax() => Get.toNamed('/fax/send');
  void openUploadSheet() => showUploadSheet();
  void openDeleteSheet(DocumentItemModel doc) => confirmDelete(doc);
  void openDocumentMenu(DocumentItemModel doc) => showDocumentActions(doc);
}
