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
  });

  final String id;
  final String title;
  final String recipient;
  final String timeAgo;
  final FaxStatus status;
  final String faxNumber;
  final int pages;
  final String confirmationId;
}
