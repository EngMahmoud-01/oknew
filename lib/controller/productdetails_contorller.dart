import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/cart_data.dart';
import 'package:oknew/data/model/itemsmodel.dart';

abstract class ProductDetailsController extends GetxController {}

class ProductDetailsControllerImp extends ProductDetailsController {
  late itemsModel itemsmodel;
  MyServices? myServices;
  CartData cartdata = CartData(Get.find());
  // CartController cartController = Get.put(CartController());
  late StatusRequest statusRequest;
  int countItems = 0;
  initialData() async {
    statusRequest = StatusRequest.loading;
    itemsmodel = Get.arguments['itemsmodel'];
    countItems = await cartCountItems(itemsmodel.itemsId);
    statusRequest = StatusRequest.success;
    update();
  }

  List subitems = [
    {'name': 'red', 'id': 1, 'active': 1},
    {'name': 'black', 'id': 2, 'active': 0},
    {'name': 'yellow', 'id': 3, 'active': 0},
  ];

  cartCountItems(itemsid) async {
    statusRequest = StatusRequest.loading;
    var response = await cartdata.cartCountItems(
      myServices!.sharedPreferences.getString('id')!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        int countItems = 0;
        countItems = int.parse(response['data']);

        return countItems;
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  add(itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartdata.cartAdd(
      myServices!.sharedPreferences.getString('id')!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        // data.addAll(response['data']);
        Get.rawSnackbar(title: 'Alert', messageText: Text('Added To Cart'));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  delete(itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartdata.cartRemove(
      myServices!.sharedPreferences.getString('id')!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        // data.addAll(response['data']);
        Get.rawSnackbar(title: 'Alert', messageText: Text('Removed From Cart'));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  addcount() {
    add(itemsmodel.itemsId);
    countItems++;
    update();
  }

  deletecount() {
    delete(itemsmodel.itemsId);
    if (countItems > 0) {
      countItems--;
      update();
    }
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
}
