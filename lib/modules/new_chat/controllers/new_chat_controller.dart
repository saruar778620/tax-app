import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../home/models/home_models.dart';

class NewChatController extends GetxController {
  final int credits = 234;

  final List<RecentActivityModel> recentActivities = const [
    RecentActivityModel(
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
    ),
    RecentActivityModel(
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
    ),
    RecentActivityModel(
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
    ),
  ];

  void startNewChat() {
    Get.toNamed(AppRoutes.aiChat);
  }

  void seeAllActivities() {
    Get.toNamed(AppRoutes.chatHistory);
  }
}
