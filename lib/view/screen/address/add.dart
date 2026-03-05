import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oknew/controller/address/add_cotroller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/routes.dart';

class addAddress extends StatelessWidget {
  addAddress({super.key});

  Widget build(BuildContext context) {
    Get.put(AddAddressDetailsCotroller());
    return Scaffold(
      appBar: AppBar(title: Text(" Add New Address")),

      body: Container(
        child: GetBuilder<AddAddressDetailsCotroller>(
          builder:
              (controllerpage) => HandlingDataView(
                statusRequest: controllerpage.statusRequest,
                widget: Column(
                  children: [
                    if (controllerpage.cameraPosition != null)
                      Expanded(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            GoogleMap(
                              markers: controllerpage.markers.toSet(),
                              onTap: (LatLong) {
                                controllerpage.addMarkers(LatLong);
                              },
                              mapType: MapType.normal,
                              initialCameraPosition:
                                  controllerpage.cameraPosition!,
                              onMapCreated: (
                                GoogleMapController controllermap,
                              ) {
                                controllerpage.complatercontroller!.complete(
                                  controllermap,
                                );
                              },
                            ),
                            Positioned(
                              bottom: 10,
                              child: Container(
                                child: MaterialButton(
                                  minWidth: 200,
                                  onPressed: () {
                                    controllerpage.goToAddPartTwo();
                                  },
                                  child: Text(
                                    "Continue",
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  color: AppColor.primaryColor,
                                  textColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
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
/*
انت تحتاج ل permision و API Key
وهذا يحتاج لكريديت كارد

ويمكنك سؤال chatgpy عن كيفية الحصول عليهم


*/