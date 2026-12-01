import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/notifications_controller.dart';
import '../widgets/notification_card.dart';
import '../widgets/notifications_header.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationsController>(
      builder: (controller) {
        final items = controller.filteredNotifications;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
                      child: NotificationsHeader(
                        onMarkAllRead: controller.markAllAsRead,
                        onSearchTap: controller.toggleSearch,
                      ),
                    ),
                    if (controller.isSearchVisible)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                        child: TextField(
                          onChanged: controller.updateSearchQuery,
                          decoration: InputDecoration(
                            hintText: 'Search notifications',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: AppColors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    _buildFilterChips(controller),
                    const SizedBox(height: 14),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return NotificationCard(
                            item: item,
                            onTap: () => controller.markAsRead(item),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChips(NotificationsController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          for (int i = 0; i < controller.filters.length; i++) ...[
            InkWell(
              onTap: () => controller.selectFilter(i),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: i == controller.selectedFilterIndex
                      ? AppColors.primary
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: i == controller.selectedFilterIndex
                        ? AppColors.primary
                        : AppColors.border,
                  ),
                ),
                child: Text(
                  controller.filters[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: i == controller.selectedFilterIndex
                        ? AppColors.white
                        : AppColors.ink,
                  ),
                ),
              ),
            ),
            if (i < controller.filters.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
