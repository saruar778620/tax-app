enum FaxStatus {
  delivered,
  sending,
  failed,
}

class FaxHistoryItemModel {
  const FaxHistoryItemModel({
    required this.id,
    required this.fileName,
    required this.recipient,
    required this.dateTime,
    required this.status,
  });

  final String id;
  final String fileName;
  final String recipient;
  final String dateTime;
  final FaxStatus status;

  String get statusLabel {
    switch (status) {
      case FaxStatus.delivered:
        return 'Delivered';
      case FaxStatus.sending:
        return 'Sending';
      case FaxStatus.failed:
        return 'Failed';
    }
  }
}
