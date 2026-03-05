import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/orders/archive_data.dart';
import 'package:oknew/data/model/ordersdetails.dart';

import 'package:oknew/data/model/pendingmodel.dart';

class ArchiveController extends GetxController {
  List<orderDatailsModel> data = [];
  ordersArchiveData orderarchivedata = Get.put(ordersArchiveData(Get.find()));
  MyServices? myServices;
  StatusRequest? statusRequest;

  printOrderType(String val) {
    if (val == "0") {
      return "delivery";
    } else {
      return "Drive Thrue";
    }
  }

  printPaymentMethod(String val) {
    if (val == "0") {
      return "Cash on Delivery";
    } else {
      return "Payment Card";
    }
  }

  printOrderStatus(String val) {
    if (val == "0") {
      return "Pending Approval";
    } else if (val == "1") {
      return "Preparing";
    } else if (val == "2") {
      return "The delivery man get it";
    } else if (val == "3") {
      return "on The Way";
    } else {
      return "Archieved";
    }
  }

  getOrder() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderarchivedata.archiveData(
      myServices!.sharedPreferences.getString('id')!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => orderDatailsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  submitRating(String ordersid, double rating, String comment) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderarchivedata.ratingData(ordersid, rating, comment);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        getOrder();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  refreshOrder() {
    getOrder();
  }

  @override
  void onInit() {
    getOrder();
    super.onInit();
  }
}
