import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/constant/routes.dart';

class AddAddressDetailsCotroller extends GetxController {
  Completer<GoogleMapController>? complatercontroller;
  Position? position;
  StatusRequest statusRequest = StatusRequest.loading;
  List<Marker> markers = [];
  double? lat;
  double? long;
  CameraPosition? cameraPosition;
  /********************************** */
  addMarkers(LatLng latlng) {
    markers.clear();
    markers.add(Marker(markerId: MarkerId("1"), position: latlng));
    lat = latlng.latitude;
    long = latlng.longitude;
    update();
  }

  goToAddPartTwo() {
    Get.toNamed(
      AppRoute.addressaddparttwo,
      arguments: {'lat': lat.toString(), 'long': long.toString()},
    );
  }

  getCurrentLocation() async {
    position = await Geolocator.getCurrentPosition();
    cameraPosition = CameraPosition(
      target: LatLng(position!.latitude, position!.longitude),
      zoom: 14.4746,
    );
    addMarkers(LatLng(position!.latitude, position!.longitude));
    statusRequest = StatusRequest.none;
    update();
  }

  @override
  void onInit() {
    getCurrentLocation();
    complatercontroller = Completer<GoogleMapController>();
    super.onInit();
  }
}
