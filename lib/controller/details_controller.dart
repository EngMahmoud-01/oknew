import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/orders/details_data.dart';
import 'package:oknew/data/model/cartmodel.dart';
import 'package:oknew/data/model/ordersdetails.dart';

class DetailsController extends GetxController {
  DetailsData detailsdata = DetailsData(Get.find());
  MyServices? myServices;
  List<CartModel> data = [];
  late StatusRequest statusRequest;
  Completer<GoogleMapController>? complatercontroller;
  List<Marker> markers = [];
  Position? position;
  double? lat;
  double? long;
  CameraPosition? cameraPosition;
  late orderDatailsModel orderdetailsmodel;
  initialData() {
    if (orderdetailsmodel.ordersType == "0") {
      cameraPosition = CameraPosition(
        target: LatLng(
          orderdetailsmodel.addressLat!,
          orderdetailsmodel.addressLong!,
        ),
        zoom: 12.4746,
      );
      markers.add(
        Marker(
          markerId: MarkerId("1"),
          position: LatLng(
            orderdetailsmodel.addressLat!,
            orderdetailsmodel.addressLong!,
          ),
        ),
      );
    }
  }

  getData() async {
    statusRequest = StatusRequest.loading;
    var response = await detailsdata.getData(orderdetailsmodel.ordersId!);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => CartModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    orderdetailsmodel = Get.arguments['ordersmodel'];
    super.onInit();
  }
}
