import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/services/services.dart';

class SettingsController extends GetxController {
  MyServices myServices = MyServices();

  logout() {
    String userid = myServices.sharedPreferences.getString("id")!;
    FirebaseMessaging.instance.unsubscribeFromTopic("users");
    FirebaseMessaging.instance.unsubscribeFromTopic("user$userid");
    myServices.sharedPreferences.clear();
    Get.offAllNamed(AppRoute.login);
  }
}
