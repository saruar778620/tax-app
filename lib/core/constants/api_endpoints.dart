class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl =
      'https://data-kinfolk-stopper.ngrok-free.dev/api/v1';

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendOtp = '/auth/resend-otp';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetOtp = '/auth/verify-reset-otp';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';

  static const String me = '/users/me';
  static const String mePrivacy = '/users/me/privacy';
  static const String meNotificationSettings =
      '/users/me/notification-settings';
  static const String acceptAiDisclaimer = '/users/me/accept-ai-disclaimer';
  static const String exportMyData = '/users/me/export';
  static const String deviceToken = '/users/me/device-token';
  static const String deleteAllChats = '/users/me/chats';
  static const String deleteAllDocuments = '/users/me/documents';

  static const String home = '/home';

  static const String plans = '/plans';
  static const String subscription = '/subscription';
  static const String restorePurchases = '/subscription/restore';

  static const String chatSuggestions = '/chats/suggestions';
  static const String chats = '/chats';
  static String chat(String id) => '/chats/$id';
  static String chatMessages(String id) => '/chats/$id/messages';
  static String messageRetry(String chatId, String msgId) =>
      '/chats/$chatId/messages/$msgId/retry';
  static String messageFeedback(String chatId, String msgId) =>
      '/chats/$chatId/messages/$msgId/feedback';
  static const String deleteOlderPreview = '/chats/delete-older/preview';
  static const String deleteOlder = '/chats/delete-older';

  static const String irsInfo = '/tax/irs';
  static const String taxStates = '/tax/states';
  static String taxState(String code) => '/tax/states/$code';
  static const String taxOffices = '/tax/offices';
  static String taxOffice(String id) => '/tax/offices/$id';

  static const String documentCategories = '/documents/categories';
  static const String documents = '/documents';
  static String document(String id) => '/documents/$id';
  static String documentFile(String id) => '/documents/$id/file';
  static String documentUrl(String id) => '/documents/$id/url';

  static const String forms = '/forms';
  static String form(String id) => '/forms/$id';
  static String saveForm(String id) => '/forms/$id/save';

  static const String faxes = '/faxes';
  static String fax(String id) => '/faxes/$id';
  static String retryFax(String id) => '/faxes/$id/retry';

  static const String articleCategories = '/articles/categories';
  static const String articles = '/articles';
  static String article(String id) => '/articles/$id';
  static String saveArticle(String id) => '/articles/$id/save';

  static const String notifications = '/notifications';
  static String markNotificationRead(String id) =>
      '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';

  static const String faqCategories = '/faqs/categories';
  static const String faqs = '/faqs';
  static const String supportTopics = '/support/topics';
  static const String supportTickets = '/support/tickets';
  static const String contentTerms = '/content/terms';
  static const String contentPrivacy = '/content/privacy';
  static const String contentAiDisclaimer = '/content/ai-disclaimer';
}
