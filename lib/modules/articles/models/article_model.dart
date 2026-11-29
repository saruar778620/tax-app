class ArticleModel {
  const ArticleModel({
    required this.id,
    required this.category,
    required this.title,
    required this.tag,
    required this.readTime,
    required this.imageAsset,
    this.isSaved = true,
  });

  final String id;
  final String category;
  final String title;
  final String tag;
  final String readTime;
  final String imageAsset;
  final bool isSaved;

  ArticleModel copyWith({bool? isSaved}) {
    return ArticleModel(
      id: id,
      category: category,
      title: title,
      tag: tag,
      readTime: readTime,
      imageAsset: imageAsset,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
