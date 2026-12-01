class DocumentItemModel {
  const DocumentItemModel({
    required this.id,
    required this.title,
    required this.timestamp,
    required this.category,
    this.isIrsForm = false,
  });

  final String id;
  final String title;
  final String timestamp;
  final String category;
  final bool isIrsForm;

  factory DocumentItemModel.fromJson(Map<String, dynamic> json) {
    final created = json['createdAt'] ?? json['created_at'] ?? json['updatedAt'];
    final categoryValue = json['category'];
    return DocumentItemModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: (json['name'] ?? json['filename'] ?? json['originalName'] ?? 'Document')
          .toString(),
      timestamp: created?.toString() ?? '',
      category: (categoryValue is Map
              ? (categoryValue['key'] ?? categoryValue['name'])
              : categoryValue ?? '')
          .toString(),
    );
  }
}
