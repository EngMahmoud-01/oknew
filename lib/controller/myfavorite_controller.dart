import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
// import 'package:oknew/data/datasource/remote/favorite.dart';
import 'package:oknew/data/datasource/remote/myfavorite_data.dart';
import 'package:oknew/data/model/myfavoritemodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyFavoriteController extends GetxController {
  StatusRequest? statusRequest;

  MyServices? myServices;
  myFavoriteData myfavoritedata = myFavoriteData(Get.find());
  SharedPreferences? sharedPreferences;
  List<myFavoriteModel> data = [];

  getData() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await myfavoritedata.getData(
      myServices!.sharedPreferences.getString('id')!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List responsedata = response['data'];
        data.addAll(responsedata.map((e) => myFavoriteModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  deleteFromFavorite(String favoriteid) {
    data.removeWhere((element) => element.favoriteId == favoriteid);
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
