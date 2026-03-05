import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/orders/notification_data.dart';

class NotificationController extends GetxController {
  NotificationData notificationData = NotificationData(Get.find());

  List data = [];
  late StatusRequest statusRequest;
  MyServices? myServices;
  getData() async {
    statusRequest = StatusRequest.loading;
    var response = await notificationData.getData(
      myServices!.sharedPreferences.getString("id")!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
