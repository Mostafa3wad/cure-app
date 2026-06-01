class ApiEndpoints {
  static const String baseUrl = 'https://cure-doctor-booking.runasp.net/';

  //Auth
  static const String login = 'api/Identity/Accounts/login';
  static const String verifyLogin = 'api/Identity/Accounts/verify-login';
  static const String register = 'api/Identity/Accounts/Register';
  static const String verifyRegister = 'api/Identity/Accounts/verify-register';
  static const String logout = 'api/Identity/Accounts/logout';
  static const String refreshToken = 'api/Identity/Accounts/refresh-token';
  static const String googleLogin = 'api/Identity/Accounts/google-login';
  static const String resendOtp = 'api/Identity/Accounts/resend-otp';
  static const String getProfile = 'api/profile/editprofile/getprofile';

  //profile
  static const String updateProfile = 'api/profile/editprofile/updateprofile';
  static const String getNotificationsSettings =
      'api/Profile/NotificationSettings';
  static const String notificationsToggle =
      'api/Profile/NotificationSettings/toggle';

  //FAQs
  static const String getFAQs = 'api/profile/faq';

  //Policy
  static const String getPolicy = 'api/Profile/Policy/getpolicy';

  // Payment
  static const String getCards = 'api/Profile/PaymentMethods/getall/';
  static const String addCard = 'api/profile/paymentmethods/add/';
  static const String deleteCard = 'api/profile/paymentmethods/delete/';

  // Home and Map
  static const String searchByLocation =
      'api/Customer/SearchData/SearchByLocation';

  //Notifications
  static const String getNotifications =
      'api/Customer/Notifications/GetNotificationsByUser';
  static const String markNotificationAsRead =
      'api/Customer/Notifications/MarkAsRead/';

  // Chat
  static const String startChat = 'api/chat/chat/startChat';
  static const String sendMessageRest = 'api/chat/chat/send';
  static const String getChats = 'api/chat/chat/chats';
  static const String markFavourite = 'api/chat/chat/chatfavourite';
  static const String hub = 'https://cure-doctor-booking.runasp.net/ChatHub';
}
