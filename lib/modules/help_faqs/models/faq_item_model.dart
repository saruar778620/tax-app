class FaqItemModel {
  const FaqItemModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
  });

  final int id;
  final String question;
  final String answer;
  final String category;
}
