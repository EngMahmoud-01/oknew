import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/pending_controller.dart';

requestPermissionNotification() async {
  NotificationSettings settings = await FirebaseMessaging.instance
      .requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
}

fcmconfig() {
  FirebaseMessaging.onMessage.listen((message) {
    print(message.notification!.title);
    print(message.notification!.body);
    FlutterRingtonePlayer().playNotification();
    Get.snackbar(message.notification!.title!, message.notification!.body!);
    refreshPagenotifacation(message.data);
  });
}

refreshPagenotifacation(data) {
  print(data['pageid']);
  print(data['pagename']);
  print(Get.currentRoute);
  if (Get.currentRoute == "/orderspending" &&
      data['pagename'] == "refreshorderpending")
  //refreshorderpending موجود بالباكند
  {
    PendingController controller = Get.find();
    controller.refreshOrder();
  }
}
