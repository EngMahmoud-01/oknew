import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/items_data.dart';
import 'package:oknew/data/model/itemsmodel.dart';

abstract class ItemsController extends GetxController {
  intialData();
  changeCate(val, catval);

  getItems(String categoryid, String userid);
  goToPageProductDetails(itemsModel itemsmodel);
}

class ItemsControllerImp extends ItemsController {
  TextEditingController? search;
  List<itemsModel> listdatamodel = [];
  List categories = [];
  String? catid;
  String? deliverytime;
  int? selectedcate;
  MyServices myServices = Get.find();
  ItemsData itemsData = ItemsData(Get.find());

  List data = [];

  late StatusRequest statusRequest;

  getItems(categoryid, my) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await itemsData.getData(
      categoryid,
      myServices.sharedPreferences.getString('id')!,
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
  changeCate(val, cateval) {
    selectedcate = val;
    catid = cateval;
    getItems(catid!, myServices.sharedPreferences.getString('id')!);
    update();
  }

  @override
  intialData() {
    deliverytime = myServices.sharedPreferences.getString("deliverytime");
    getItems(catid!, myServices.sharedPreferences.getString('id')!);
    catid = Get.arguments['catid'];
    categories = Get.arguments['categories'];
    selectedcate = Get.arguments['selectedcate'];
  }

  @override
  goToPageProductDetails(itemsModel itemsmodel) {
    Get.toNamed(AppRoute.productdetails, arguments: {'itemsmodel': itemsmodel});
  }

  //********************************* */
  searchData() async {
    statusRequest = StatusRequest.loading;
    var response = await itemsData.searchData(search!.text);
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

  bool isSearch = true;
  checkSearch(val) {
    if (val == '') {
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
  void onInit() {
    intialData();
    searchData();
    search = TextEditingController();
    super.onInit();
  }
}
