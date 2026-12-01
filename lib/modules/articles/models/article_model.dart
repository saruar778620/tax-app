class ArticleCategory {
  const ArticleCategory({required this.id, required this.name});

  final String id;
  final String name;

  factory ArticleCategory.fromJson(Map<String, dynamic> json) {
    return ArticleCategory(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      name: (json['name'] ?? json['title'] ?? 'Category').toString(),
    );
  }
}

class ArticleModel {
  const ArticleModel({
    required this.id,
    required this.category,
    required this.title,
    required this.tag,
    required this.readTime,
    required this.imageAsset,
    this.imageUrl = '',
    this.content = '',
    this.isSaved = false,
  });

  final String id;
  final String category;
  final String title;
  final String tag;
  final String readTime;
  final String imageAsset;
  final String imageUrl;
  final String content;
  final bool isSaved;

  factory ArticleModel.fromJson(
    Map<String, dynamic> json, {
    required String fallbackImageAsset,
  }) {
    final categoryValue = json['category'];
    final categoryMap = categoryValue is Map
        ? Map<String, dynamic>.from(categoryValue)
        : const <String, dynamic>{};
    return ArticleModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      category:
          (categoryMap['name'] ?? categoryValue ?? json['categoryName'] ?? '')
              .toString(),
      title: (json['title'] ?? 'Untitled article').toString(),
      tag: (json['tag'] ?? json['topic'] ?? '').toString(),
      readTime: (json['readTime'] ?? json['readingTime'] ?? '').toString(),
      imageAsset: fallbackImageAsset,
      imageUrl: (json['imageUrl'] ?? json['thumbnail'] ?? json['image'] ?? '')
          .toString(),
      content: (json['content'] ?? json['body'] ?? json['description'] ?? '')
          .toString(),
      isSaved: json['isSaved'] == true || json['saved'] == true,
    );
  }

  ArticleModel copyWith({
    String? content,
    bool? isSaved,
  }) {
    return ArticleModel(
      id: id,
      category: category,
      title: title,
      tag: tag,
      readTime: readTime,
      imageAsset: imageAsset,
      imageUrl: imageUrl,
      content: content ?? this.content,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
