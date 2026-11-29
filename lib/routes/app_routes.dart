/// Typed route constants for GetX named navigation.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String createAccount = '/create-account';
  static const String verifyEmail = '/verify-email';
  static const String forgetPassword = '/forget-password';
  static const String verificationCode = '/verification-code';
  static const String resetPassword = '/reset-password';

  // Main & Notifications
  static const String home = '/home';
  static const String notifications = '/notifications';
  static const String notificationUpdates = '/notification-updates';

  // AI Chat
  static const String aiChat = '/ai-chat';
  static const String newChat = '/new-chat';
  static const String aiChatConversation = '/ai-chat/conversation';
  static const String chatHistory = '/chat-history';

  // Subscription
  static const String upgrade = '/upgrade';
  static const String chooseSubscription = '/choose-subscription';
  static const String mySubscription = '/subscription/details';
  static const String trialEnded = '/subscription/trial-ended';
  static const String documents = '/documents';
  static const String documentCategories = '/documents/categories';
  static const String categoryPdfs = '/documents/category-pdfs';
  static const String previewEdit = '/documents/preview-edit';
  static const String irsFormsBrowse = '/documents/irs-forms';
  static const String irsFormDetails = '/documents/irs-form-details';
  static const String pdfEditor = '/documents/pdf-editor';
  static const String sendFax = '/fax/send';
  static const String selectFaxDocument = '/fax/select-document';
  static const String addFaxDetails = '/fax/add-details';
  static const String sendingFax = '/fax/sending';
  static const String faxSent = '/fax/sent';
  static const String faxFailed = '/fax/failed';
  static const String faxHistory = '/fax/history';
  static const String faxDetails = '/fax/details';
  static const String taxResources = '/tax-resources';
  static const String categories = '/categories';
  static const String articles = '/articles';
  static const String articleDetails = '/articles/details';
  static const String savedArticles = '/saved-articles';


  //Tax Resources
  static const String irsContact = '/tax-services/irs-contact';
  static const String irsHelplines = '/tax-services/irs-helplines';
  static const String findIrsOffices = '/tax-services/find-irs';
  static const String nearbyIrsOffices = '/tax-services/nearby-irs';
  static const String irsOfficeDetails = '/tax-services/irs-office-details';
  static const String stateTaxAgencySelect = '/tax-services/state-agency';
  static const String stateAgencyDetails = '/tax-services/state-details';
  static const String idmeAccount = '/tax-services/idme';
  static const String irsPaymentPortal = '/tax-services/payment-portal';

  // Profile & Support
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String deleteAccount = '/delete-account';
  static const String accountDeleted = '/account-deleted';
  static const String helpFaqs = '/help-faqs';
  static const String contactSupport = '/contact-support';
  static const String supportRequestSent = '/support-request-sent';
  static const String terms = '/terms';
  static const String privacy = '/privacy';
  static const String privacyPolicy = '/privacy-policy';
  static const String dataPrivacy = '/data-privacy';
}
