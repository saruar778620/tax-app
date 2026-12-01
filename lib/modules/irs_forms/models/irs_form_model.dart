class IrsFormModel {
  const IrsFormModel({
    required this.id,
    required this.number,
    required this.title,
    required this.description,
    required this.category,
    required this.revision,
    required this.pages,
    required this.fileSize,
    required this.fileUrl,
    required this.isSaved,
  });

  final String id;
  final String number;
  final String title;
  final String description;
  final String category;
  final String revision;
  final int? pages;
  final String fileSize;
  final String? fileUrl;
  final bool isSaved;

  factory IrsFormModel.fromJson(Map<String, dynamic> json) {
    final categoryValue = json['category'];
    final number = _value(json, ['formNumber', 'form_number', 'number', 'code']);
    final rawPages = json['pages'] ?? json['pageCount'] ?? json['page_count'];
    return IrsFormModel(
      id: _value(json, ['id', '_id']),
      number: number,
      title: _value(json, ['title', 'name'], fallback: 'Form $number'),
      description: _value(json, ['description', 'summary']),
      category: (categoryValue is Map
              ? categoryValue['key'] ?? categoryValue['slug'] ?? categoryValue['name']
              : categoryValue ?? '')
          .toString(),
      revision: _value(json, ['revision', 'revisionYear', 'revision_year', 'year']),
      pages: rawPages is int ? rawPages : int.tryParse(rawPages?.toString() ?? ''),
      fileSize: _value(json, ['fileSize', 'file_size', 'size']),
      fileUrl: _nullableValue(
        json,
        ['fileUrl', 'file_url', 'downloadUrl', 'download_url', 'pdfUrl', 'pdf_url'],
      ),
      isSaved: json['isSaved'] == true || json['is_saved'] == true,
    );
  }

  static String _value(
    Map<String, dynamic> json,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = json[key];
      if (value != null && value.toString().isNotEmpty) return value.toString();
    }
    return fallback;
  }

  static String? _nullableValue(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    final value = _value(json, keys);
    return value.isEmpty ? null : value;
  }
}
