import 'package:flutter/widgets.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/home_data.dart';
import 'package:get/get.dart';
import 'package:oknew/data/model/itemsmodel.dart';

abstract class HomeController extends GetxController {
  initialData();
  getdata();
  goToItems(List categories, int selectedcate, String categoryid);
}

class HomeControllerImp extends HomeController {
  MyServices myServices = Get.find();
  List<itemsModel> listdatamodel = [];
  TextEditingController? search;
  String? username;
  String? id;
  String titleHomeCard = "";
  String bodyHomeCard = "";
  String deliveryTime = "";
  HomeData homedata = HomeData(Get.find());
  String? lang;
  // List data = [];
  List categories = [];
  List settingsdata = [];
  List items = [];

  late StatusRequest statusRequest;

  @override
  initialData() {
    lang = myServices.sharedPreferences.getString('lang');
    username = myServices.sharedPreferences.getString("username");
    id = myServices.sharedPreferences.getString("id");
  }

  @override
  void onInit() {
    search = TextEditingController();
    getdata();
    initialData();
    super.onInit();
  }

  bool isSearch = true;
  checkSearch(val) {
    if (val == '') {
      statusRequest = StatusRequest.none;
      isSearch = false;
    }
    update();
  }

  onSearchItems() {
    isSearch = true;
    searchData();
    update();
  }

  @override
  getdata() async {
    statusRequest = StatusRequest.loading;
    var response = await homedata.getData();
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        categories.addAll(response['categories']['data']);
        items.addAll(response['items']['data']);
        settingsdata.addAll(response['settings']['data']);
        titleHomeCard = settingsdata[0]['settings_titlehome'];
        bodyHomeCard = settingsdata[0]['settings_bodyhome'];
        deliveryTime = settingsdata[0]['settings_deliverytime'];
        myServices.sharedPreferences.setString("deliverytime", deliveryTime);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  searchData() async {
    statusRequest = StatusRequest.loading;
    var response = await homedata.searchData(search!.text);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        listdatamodel.clear();
        List responsedata = response['data'];
        listdatamodel.addAll(responsedata.map((e) => itemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToItems(categories, selectedcate, categoryid) {
    Get.toNamed(
      AppRoute.items,
      arguments: {
        "categories": categories,
        "selectedcate": selectedcate,
        "catid": categoryid,
      },
    );
  }

  goToPageProductDetails(itemsModel itemsmodel) {
    Get.toNamed(AppRoute.productdetails, arguments: {'itemsmodel': itemsmodel});
  }
}
