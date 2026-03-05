import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/view/screen/orders/tracking_controller.dart';

class ordersTracking extends StatelessWidget {
  ordersTracking({super.key});
  Widget build(BuildContext context) {
    Get.put(TrackingController());
    return Scaffold(
      appBar: AppBar(title: Text("tracking Orders")),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: GetBuilder<TrackingController>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest!,
                widget: Column(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: GoogleMap(
                          polylines: controller.polylineset,
                          markers: controller.markers.toSet(),
                          mapType: MapType.normal,
                          initialCameraPosition: controller.cameraPosition!,
                          onMapCreated: (GoogleMapController controllermap) {
                            controller.googleMapController = controllermap;
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}
