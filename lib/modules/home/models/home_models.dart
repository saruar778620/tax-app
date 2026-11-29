class RecentActivityModel {
  const RecentActivityModel({
    required this.title,
    required this.subtitle,
    required this.timeAgo,
  });

  final String title;
  final String subtitle;
  final String timeAgo;
}

class TaxResourceModel {
  const TaxResourceModel({
    required this.category,
    required this.title,
    required this.tag,
    required this.readTime,
    required this.imageAsset,
  });

  final String category;
  final String title;
  final String tag;
  final String readTime;
  final String imageAsset;
}
