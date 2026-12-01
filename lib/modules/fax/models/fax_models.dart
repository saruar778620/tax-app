enum FaxStatus { failed, sending, delivered }

class FaxHistoryItem {
  const FaxHistoryItem({
    required this.id,
    required this.title,
    required this.recipient,
    required this.timeAgo,
    required this.status,
    required this.faxNumber,
    required this.pages,
    required this.confirmationId,
    this.documentId = '',
    this.note = '',
  });

  final String id;
  final String title;
  final String recipient;
  final String timeAgo;
  final FaxStatus status;
  final String faxNumber;
  final int pages;
  final String confirmationId;
  final String documentId;
  final String note;

  factory FaxHistoryItem.fromJson(Map<String, dynamic> json) {
    final document = json['document'];
    final documentMap = document is Map
        ? Map<String, dynamic>.from(document)
        : const <String, dynamic>{};
    return FaxHistoryItem(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: (json['documentName'] ??
              documentMap['name'] ??
              documentMap['filename'] ??
              'Document')
          .toString(),
      recipient: (json['recipientName'] ?? json['recipient'] ?? '').toString(),
      timeAgo: (json['sentAt'] ??
              json['createdAt'] ??
              json['updatedAt'] ??
              '')
          .toString(),
      status: _statusFromJson(json['status']),
      faxNumber: (json['faxNumber'] ?? '').toString(),
      pages: _toInt(json['pages'] ?? json['pageCount']),
      confirmationId:
          (json['confirmationId'] ?? json['providerRef'] ?? '').toString(),
      documentId: (json['documentId'] ??
              json['document_id'] ??
              documentMap['id'] ??
              documentMap['_id'] ??
              documentMap['documentId'] ??
              '')
          .toString(),
      note: (json['note'] ?? '').toString(),
    );
  }

  static FaxStatus _statusFromJson(dynamic value) {
    return switch (value.toString().toLowerCase()) {
      'delivered' => FaxStatus.delivered,
      'failed' => FaxStatus.failed,
      _ => FaxStatus.sending,
    };
  }

  static int _toInt(dynamic value) => value is int
      ? value
      : int.tryParse(value?.toString() ?? '') ?? 0;
}
