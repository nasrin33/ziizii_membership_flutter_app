class Appurl {
  static const String baseUrl = "https://members.ziiziiisland.com/api/";

  static const String login = "${baseUrl}login/send-otp";
  static const String verify_otp = "${baseUrl}login/verify-otp";
  static const String outlet_list = "${baseUrl}outlets";
  static const String subscription_list = "${baseUrl}subscription/active?limit=10&page=1";
  static const String subscription_info = "${baseUrl}subscription/info";
  // static const String delete_subscription = "${baseUrl}enter/subscription/13";



  static const String logout = "${baseUrl}logout";

  // static const String create_scanner = "${baseUrl}/belt/ajax";

  static String createScanner(int subscriptionId) =>
      "${baseUrl}subscription/$subscriptionId/scanner";


static String subscriptionActiveList({int limit = 10, int page = 1}) {
    return "${baseUrl}subscription/active?limit=$limit&page=$page";
  }


static String subscriptionExpiredList({int limit = 10, int page = 1}) {
    return "${baseUrl}subscription/expired?limit=$limit&page=$page";
  }
  

static String subscriptionUnpaidList({int limit = 10, int page = 1}) {
    return "${baseUrl}subscription/unpaid?limit=$limit&page=$page";
  }


static String deleteSubscription(int subscriptionId) =>
      "${baseUrl}enter/subscription/$subscriptionId";

static String scanHistory(int subscriptionId) =>
      "${baseUrl}get/subscription/$subscriptionId/history";


}
