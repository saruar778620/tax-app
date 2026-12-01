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
    final document = json['document'] is Map
        ? Map<String, dynamic>.from(json['document'] as Map)
        : json['file'] is Map
            ? Map<String, dynamic>.from(json['file'] as Map)
            : json;
    final created = document['createdAt'] ??
        document['created_at'] ??
        document['updatedAt'] ??
        json['createdAt'] ??
        json['created_at'];
    final categoryValue = document['category'] ?? json['category'];
    return DocumentItemModel(
      id: (document['id'] ??
              document['_id'] ??
              document['documentId'] ??
              json['id'] ??
              json['_id'] ??
              '')
          .toString(),
      title: (document['name'] ??
              document['filename'] ??
              document['originalName'] ??
              json['name'] ??
              json['filename'] ??
              'Document')
          .toString(),
      timestamp: created?.toString() ?? '',
      category: (categoryValue is Map
              ? (categoryValue['key'] ?? categoryValue['name'])
              : categoryValue ?? '')
          .toString(),
    );
  }
}
