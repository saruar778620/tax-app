import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/help_faqs_controller.dart';
import '../widgets/faq_accordion_item.dart';
import '../widgets/faq_category_chips.dart';
import '../widgets/faq_search_bar.dart';
import '../widgets/help_faqs_header.dart';
import '../widgets/still_need_help_card.dart';

class HelpFaqsView extends StatelessWidget {
  const HelpFaqsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HelpFaqsController>(
      init: Get.isRegistered<HelpFaqsController>()
          ? Get.find<HelpFaqsController>()
          : HelpFaqsController(),
      builder: (controller) {
        final faqs = controller.filteredFaqs;
        return Scaffold(
          body: SizedBox.expand(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.loginBackground),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HelpFaqsHeader(),
                      const SizedBox(height: 18),
                      FaqSearchBar(
                        controller: controller.searchTextController,
                        onChanged: controller.updateSearchQuery,
                        onClear: controller.clearSearch,
                      ),
                      const SizedBox(height: 16),
                      FaqCategoryChips(
                        categories: controller.categories,
                        selectedCategory: controller.selectedCategory,
                        onCategorySelected: controller.selectCategory,
                      ),
                      const SizedBox(height: 16),
                      if (faqs.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Column(
                            children: [
                              Icon(Icons.search_off_rounded,
                                  size: 40, color: AppColors.lightGrey),
                              SizedBox(height: 8),
                              Text(
                                'No questions found',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Try a different keyword or category.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: faqs.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final faq = faqs[index];
                            return FaqAccordionItem(
                              faq: faq,
                              isExpanded: controller.isExpanded(faq.id),
                              onTap: () => controller.toggleExpand(faq.id),
                            );
                          },
                        ),
                      const SizedBox(height: 16),
                      StillNeedHelpCard(
                        onContactPressed: controller.contactSupport,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
