import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/address_data.dart';

class AddAddressPartTwoCotroller extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  String? lat;
  String? long;
  AddressData? addressData;
  MyServices myServices = Get.find();
  List data = [];
  TextEditingController? addressname;
  TextEditingController? city;
  TextEditingController? street;
  initialData() {
    addressname = TextEditingController();
    city = TextEditingController();
    street = TextEditingController();
    lat = Get.arguments['lat'];
    long = Get.arguments['long'];
  }

  addAddress() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addressData!.addData(
      myServices.sharedPreferences.getString('id')!,
      addressname!.text,
      city!.text,
      street!.text,
      lat!,
      long!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.offAllNamed(AppRoute.homepage);
        Get.snackbar("Success", "You Added The Address!");
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
}
