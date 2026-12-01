import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'core/controllers/app_controller.dart';
import 'core/network/api_client.dart';
import 'core/services/auth_service.dart';
import 'core/services/storage_service.dart';
import 'modules/ai_chat/controllers/ai_chat_controller.dart';
import 'modules/ai_chat/services/ai_chat_service.dart';
import 'modules/ai_chat_conversation/controllers/ai_chat_conversation_controller.dart';
import 'modules/articles/controllers/articles_controller.dart';
import 'modules/articles/services/articles_service.dart';
import 'modules/chat_history/controllers/chat_history_controller.dart';
import 'modules/create_account/controllers/create_account_controller.dart';
import 'modules/documents/controllers/documents_controller.dart';
import 'modules/documents/services/documents_service.dart';
import 'modules/fax/controllers/fax_controller.dart';
import 'modules/fax/services/fax_service.dart';
import 'modules/help_content/services/help_content_service.dart';
import 'modules/help_faqs/controllers/help_faqs_controller.dart';
import 'modules/home/controllers/home_controller.dart';
import 'modules/home/services/home_service.dart';
import 'modules/irs_forms/controllers/irs_forms_controller.dart';
import 'modules/irs_forms/services/irs_forms_service.dart';
import 'modules/login/controllers/login_controller.dart';
import 'modules/new_chat/controllers/new_chat_controller.dart';
import 'modules/notifications/controllers/notifications_controller.dart';
import 'modules/notifications/services/notifications_service.dart';
import 'modules/onboarding/controllers/onboarding_controller.dart';
import 'modules/profile/controllers/profile_controller.dart';
import 'modules/profile/services/profile_service.dart';
import 'modules/reset_password/controllers/reset_password_controller.dart';
import 'modules/splash/controllers/splash_controller.dart';
import 'modules/subscription/controllers/subscription_controller.dart';
import 'modules/subscription/services/subscription_service.dart';
import 'modules/tax_services/controllers/tax_services_controller.dart';
import 'modules/tax_services/services/tax_services_service.dart';
import 'modules/verification_code/controllers/verification_code_controller.dart';
import 'modules/verify_email/controllers/verify_email_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    final storage = Get.find<StorageService>();

    Get.put(ApiClient(storage: storage), permanent: true);
    Get.put(
      AuthService(apiClient: Get.find<ApiClient>(), storage: storage),
      permanent: true,
    );
    Get.put(
      AiChatService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      ProfileService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      HomeService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      SubscriptionService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      TaxServicesService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      DocumentsService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      IrsFormsService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      FaxService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      ArticlesService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      NotificationsService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put(
      HelpContentService(apiClient: Get.find<ApiClient>()),
      permanent: true,
    );

    Get.lazyPut<AppController>(() => AppController(), fenix: true);
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<OnboardingController>(() => OnboardingController(), fenix: true);
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<CreateAccountController>(
      () => CreateAccountController(),
      fenix: true,
    );
    Get.lazyPut<VerifyEmailController>(
      () => VerifyEmailController(),
      fenix: true,
    );
    Get.lazyPut<VerificationCodeController>(
      () => VerificationCodeController(),
      fenix: true,
    );
    Get.lazyPut<ResetPasswordController>(
      () => ResetPasswordController(),
      fenix: true,
    );
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<NotificationsController>(
      () => NotificationsController(),
      fenix: true,
    );
    Get.lazyPut<AiChatController>(() => AiChatController(), fenix: true);
    Get.lazyPut<NewChatController>(() => NewChatController(), fenix: true);
    Get.lazyPut<AiChatConversationController>(
      () => AiChatConversationController(),
      fenix: true,
    );
    Get.lazyPut<ChatHistoryController>(
      () => ChatHistoryController(),
      fenix: true,
    );
    Get.lazyPut<SubscriptionController>(
      () => SubscriptionController(),
      fenix: true,
    );
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<HelpFaqsController>(() => HelpFaqsController(), fenix: true);
    Get.lazyPut<TaxServicesController>(
      () => TaxServicesController(),
      fenix: true,
    );
    Get.lazyPut<DocumentsController>(() => DocumentsController(), fenix: true);
    Get.lazyPut<IrsFormsController>(() => IrsFormsController(), fenix: true);
    Get.lazyPut<FaxController>(() => FaxController(), fenix: true);
    Get.lazyPut<ArticlesController>(() => ArticlesController(), fenix: true);
  }
}
