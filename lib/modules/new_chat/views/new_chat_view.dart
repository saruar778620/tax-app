import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../routes/app_routes.dart';
import '../../home/controllers/home_controller.dart';
import '../../home/widgets/home_bottom_nav_bar.dart';
import '../widgets/new_chat_body.dart';

class NewChatView extends StatelessWidget {
  const NewChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: 4,
        onTap: (index) {
          Get.find<HomeController>().changeNavIndex(index);
          Get.until((route) => route.settings.name == AppRoutes.home);
        },
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          const NewChatBody(),
        ],
      ),
    );
  }
}
