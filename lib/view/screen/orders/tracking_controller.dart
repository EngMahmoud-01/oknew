import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/getdecodepolyline.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/model/ordersdetails.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingController extends GetxController {
  late orderDatailsModel orderdetailsmodel;

  MyServices? myServices;

  List<Marker> markers = [];

  Set<Polyline> polylineset = {};

  CameraPosition? cameraPosition;

  StatusRequest? statusRequest = StatusRequest.success;
  GoogleMapController? googleMapController;
  //dest->موقع الزبون
  double? destlat;
  double? destlong;
  // موقع يلي انا موجود فيه
  double? currentlong;
  double? currentlat;

  initialData() {
    cameraPosition = CameraPosition(
      target: LatLng(
        orderdetailsmodel.addressLat!,
        orderdetailsmodel.addressLong!,
      ),
      zoom: 12.4746,
    );
    markers.add(
      Marker(
        markerId: MarkerId("current"),
        position: LatLng(
          orderdetailsmodel.addressLat!,
          orderdetailsmodel.addressLong!,
        ),
      ),
    );
  }

  getLocationdelivery() {
    FirebaseFirestore.instance
        .collection("delivery")
        .doc(orderdetailsmodel.ordersId)
        .snapshots()
        .listen((event) {
          if (event.exists) {
            destlat = event.get("lat");
            destlong = event.get("long");
            updateMarkerUpdate(destlat!, destlong!);
          }
        });
  }

  updateMarkerUpdate(double newlat, double newlong) {
    markers.removeWhere((element) => element.markerId.value == "dest");
    markers.add(
      Marker(markerId: MarkerId("current"), position: LatLng(newlat, newlong)),
    );
  }

  initpolyline() async {
    destlong = orderdetailsmodel.addressLong!;
    destlat = orderdetailsmodel.addressLat!;
    await Future.delayed(Duration(seconds: 1));
    polylineset = await getPolyline(currentlat, currentlong, destlat, destlong);
    update();
  }

  @override
  void onInit() {
    // initpolyline();
    initialData();
    orderdetailsmodel = Get.arguments['ordersmodel'];
    super.onInit();
  }

  @override
  void onClose() {
    googleMapController!.dispose();
    super.onClose();
  }
}
/*
اولا:هنا
طبعا بعد الموافقة على الطلب من الادمن سنبدأ بالتراكينغ
وطبعا التراكينغ سيبدأ من عنا...لأنه موقع الادمن هو نفسه المطعم 
بالتالي : انشأنا getCurrentLocation()
وحطيناها بعد الموافقة وال success 
بصفحة ال accepted_controller

ثانيا:هنا
الآن يجب ان يعلم شاب التوصيل الذي استلم الطلب موقع الزبون
والزبون يجب ان يعلم موقع الشاب وطبعا يتتبعه ايضا...وهذا اسمه 
tracking
*/  