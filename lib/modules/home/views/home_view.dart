import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../documents/widgets/documents_tab_body.dart';
import '../../new_chat/widgets/new_chat_body.dart';
import '../../tax_services/widgets/tax_services_tab_body.dart';
import '../controllers/home_controller.dart';
import '../widgets/home_bottom_nav_bar.dart';
import '../widgets/home_tab_body.dart';
import '../widgets/profile_tab_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          extendBody: true,
          bottomNavigationBar: HomeBottomNavBar(
            currentIndex: controller.currentNavIndex,
            onTap: controller.changeNavIndex,
          ),
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  AppAssets.homepageBg,
                  fit: BoxFit.cover,
                ),
              ),
              IndexedStack(
                index: controller.currentNavIndex,
                children: [
                  HomeTabBody(controller: controller),
                  const TaxServicesTabBody(),
                  const DocumentsTabBody(),
                  const ProfileTabBody(),
                  const NewChatBody(),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
