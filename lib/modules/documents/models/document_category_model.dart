class DocumentCategoryModel {
  const DocumentCategoryModel({
    required this.key,
    required this.name,
    required this.description,
    required this.count,
  });

  final String key;
  final String name;
  final String description;
  final int count;

  factory DocumentCategoryModel.fromJson(Map<String, dynamic> json) {
    final key = (json['key'] ?? json['id'] ?? json['slug'] ?? json['name'] ?? 'other')
        .toString();
    final defaults = _categoryDefaults[key];
    return DocumentCategoryModel(
      key: key,
      name: (json['name'] ?? json['label'] ?? defaults?.$1 ?? key).toString(),
      description: (json['description'] ?? defaults?.$2 ?? '').toString(),
      count: _readCount(json),
    );
  }

  static int _readCount(Map<String, dynamic> json) {
    final value = json['count'] ?? json['documentCount'] ?? json['document_count'];
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static const _categoryDefaults = <String, (String, String)>{
    'income': ('Income Documents', 'Salary slips, income statements'),
    'tax_returns': ('Tax Returns', 'Previous tax returns and filings'),
    'receipts': ('Receipts', 'Payments and purchase receipts'),
    'business': ('Business Expenses', 'Invoices and business costs'),
    'other': ('Other Documents', 'Other tax-related files'),
  };
}
