import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/favorite.dart';
import 'package:shared_preferences/shared_preferences.dart';

class favoriteController extends GetxController {
  StatusRequest? statusRequest;
  FavoriteData favoriteData = FavoriteData(Get.find());
  MyServices? myServices;
  SharedPreferences? sharedPreferences;
  List data = [];
  Map isFavorite = {};
  setFavorite(id, val) {
    isFavorite[id] = val;
    update();
  }

  favoriteAdd(itemsid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.favoriteAdd(
      myServices!.sharedPreferences.getString('id')!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        // data.addAll(response['data']);
        Get.rawSnackbar(title: 'Alert', messageText: Text('Added To Favorite'));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  favoriteRemove(itemsid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.favoriteRemove(
      myServices!.sharedPreferences.getString('id')!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        // data.addAll(response['data']);
        Get.rawSnackbar(
          title: 'Alert',
          messageText: Text('Removed From Favorite'),
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
