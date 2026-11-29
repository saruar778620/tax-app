class TaxBracketSummary {
  const TaxBracketSummary({
    required this.title,
    required this.totalGross,
    required this.taxableIncome,
    required this.deductionLabel,
    required this.deductionAmount,
  });

  final String title;
  final String totalGross;
  final String taxableIncome;
  final String deductionLabel;
  final String deductionAmount;
}

class ChatMessageModel {
  const ChatMessageModel({
    required this.text,
    required this.isUser,
    this.time = '9:41 AM',
    this.bracketSummary,
  });

  final String text;
  final bool isUser;
  final String time;
  final TaxBracketSummary? bracketSummary;
}
