import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/cart_data.dart';
import 'package:oknew/data/model/cartmodel.dart';
import 'package:oknew/data/model/couponmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartController extends GetxController {
  TextEditingController couponcontroller = TextEditingController();
  Couponmodel? couponmodel;
  int discountcoupon = 0;
  String? couponname;
  String? couponid;
  CartData cartdata = CartData(Get.find());
  MyServices? myServices;
  SharedPreferences? sharedPreferences;
  StatusRequest? statusRequest;
  List<CartModel> data = [];
  double priceorders = 0.0;
  int totalcountprice = 0;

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

  getTotalPrice() {
    return (priceorders - priceorders * discountcoupon / 100);
  }

  goToPageCheckout() {
    if (data.isEmpty) Get.snackbar("Alert", "The Cart is Empty");
    return Get.toNamed(
      AppRoute.checkout,
      arguments: {
        "couponid": couponid ?? "0",
        "priceorder": priceorders.toString(),
        "discountcoupon": discountcoupon.toString(),
      },
    );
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

  resetval() {
    totalcountprice = 0;
    priceorders = 0;
    data.clear();
  }

  refreshpage() {
    resetval();
    view();
  }

  view() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartdata.cartView(
      myServices!.sharedPreferences.getString('id')!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        if (response['datacart']['status'] == 'success') {
          List dataresponse = response['cartprice'];
          Map dataresponsecountprice = response['countprice']['data'];
          data.clear();
          data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));
          totalcountprice = int.parse(dataresponsecountprice['totalcount']);
          priceorders = double.parse(dataresponsecountprice['totalprice']);
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  checkcoupon() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartdata.checkCoupon(couponcontroller.text);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        if (response['datacart']['status'] == 'success') {
          Map<String, dynamic> datacoupon = response['data'];
          couponmodel = Couponmodel.fromJson(datacoupon);
          couponname = couponmodel!.couponName;
          couponid = couponmodel!.couponId.toString();
          discountcoupon = couponmodel!.couponDiscount!;
        }
      } else {
        // statusRequest = StatusRequest.failure;
        discountcoupon = 0;
        couponname = null;
        couponid = null;
        Get.snackbar("Warning", "This Coupon is valid");
      }
    }
    update();
  }

  @override
  void onInit() {
    view();
    couponcontroller = TextEditingController();
    super.onInit();
  }
}
