class FaqItemModel {
  const FaqItemModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
  });

  final String id;
  final String question;
  final String answer;
  final String category;

  factory FaqItemModel.fromJson(Map<String, dynamic> json) {
    final categoryValue = json['category'];
    final category = categoryValue is Map
        ? (categoryValue['name'] ?? categoryValue['title'] ?? '')
        : (categoryValue ?? json['categoryName'] ?? '');
    return FaqItemModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      question: (json['question'] ?? json['title'] ?? '').toString(),
      answer: (json['answer'] ?? json['body'] ?? '').toString(),
      category: category.toString(),
    );
  }
}
