import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/address_data.dart';
import 'package:oknew/data/datasource/remote/checkout_data.dart';
import 'package:oknew/data/model/addressmodel.dart';

class CheckoutController extends GetxController {
  String? paymentMethod;
  String? deliveryType;
  String addressId = "0";
  String? couponid;
  String? priceorder;
  String? discountcoupon;
  MyServices? myServices;
  addressModel? addresmodel;
  List<addressModel> dataadress = [];
  AddressData addressData = Get.put(AddressData(Get.find()));
  CheckoutData checkoutData = Get.put(CheckoutData(Get.find()));
  StatusRequest statusRequest = StatusRequest.none;
  choosePaymentMethod(String val) {
    paymentMethod = val;
    update();
  }

  chooseDeliveryType(String val) {
    deliveryType = val;
    update();
  }

  chooseShipingAddress(String val) {
    addressId = val;
    update();
  }

  getShippingAddress() async {
    statusRequest = StatusRequest.loading;
    var response = await addressData.getData(
      myServices!.sharedPreferences.getString("id")!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        dataadress.addAll(listdata.map((e) => addressModel.fromJson(e)));
        addressId = dataadress[0].addressId.toString();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  checkout() async {
    if (deliveryType == null)
      return Get.snackbar("Error", "Select Delivery Type");
    if (paymentMethod == null)
      return Get.snackbar("Error", "Select Payment Method");
    if (dataadress.isEmpty)
      return Get.snackbar("Error", "Please Add Shipping Address");
    update();
    statusRequest = StatusRequest.loading;
    Map data = {
      "userid": myServices!.sharedPreferences.getString('id'),
      "addressid": addressId,
      "orderstype": deliveryType,
      "pricedelivery": "10",
      "ordersprice": priceorder,
      "couponid": couponid,
      "discountcoupon": discountcoupon,
      "paymentmethod": paymentMethod,
    };
    var response = await checkoutData.checkoutData(data);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.offAllNamed(AppRoute.homepage);
        Get.snackbar("Success!", "The order was successfully");
      } else {
        statusRequest = StatusRequest.none;
        Get.snackbar("Error", "Please Try Again");
      }
    }
    update();
  }

  @override
  void onInit() {
    couponid = Get.arguments['couponid'];
    priceorder = Get.arguments['priceorder'];
    discountcoupon = Get.arguments['discountcoupon'].toString();
    getShippingAddress();
    super.onInit();
  }
}
