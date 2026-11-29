class DocumentItemModel {
  const DocumentItemModel({
    required this.id,
    required this.title,
    required this.timestamp,
    required this.isIrsForm,
  });

  final String id;
  final String title;
  final String timestamp;
  final bool isIrsForm;
}
