import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oknew/controller/details_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';

class Details extends StatelessWidget {
  Details({super.key});
  Widget build(BuildContext context) {
    DetailsController controller = Get.put(DetailsController());
    return Scaffold(
      appBar: AppBar(title: Text("Orders Details")),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: GetBuilder<DetailsController>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Card(
                        child: Column(
                          children: [
                            Table(
                              children: [
                                TableRow(
                                  children: [
                                    Text(
                                      "Item Name",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Quantity",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Price",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                // TableRow(
                                //   children: [
                                //     Text(
                                //       "MacBook M1",
                                //       textAlign: TextAlign.center,
                                //     ),
                                //     Text("2", textAlign: TextAlign.center),
                                //     Text("1200", textAlign: TextAlign.center),
                                //   ],
                                // ),
                                // TableRow(
                                //   children: [
                                //     Text(
                                //       "Laptop Dell",
                                //       textAlign: TextAlign.center,
                                //     ),
                                //     Text("1", textAlign: TextAlign.center),
                                //     Text("300", textAlign: TextAlign.center),
                                //   ],
                                // ),
                                ...List.generate(
                                  controller.data.length,
                                  (index) => TableRow(
                                    children: [
                                      Text(
                                        "${controller.data[index].itemsName}",
                                        textAlign: TextAlign.center,
                                      ),
                                      Text(
                                        "${controller.data[index].itemscount}",
                                        textAlign: TextAlign.center,
                                      ),
                                      Text(
                                        "${controller.data[index].itemsPrice}",
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Total Price: ${controller.orderdetailsmodel.ordersTotalprice}\$",
                                style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (controller.orderdetailsmodel.ordersType == "0")
                      Card(
                        child: Container(
                          child: ListTile(
                            title: Text(
                              "Shipping Address",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "${controller.orderdetailsmodel.addressCity} ${controller.orderdetailsmodel.addressStreet}",
                            ),
                          ),
                        ),
                      ),
                    if (controller.orderdetailsmodel.ordersType == "0")
                      Card(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          width: double.infinity,
                          height: 300,
                          child: GoogleMap(
                            markers: controller.markers.toSet(),
                            mapType: MapType.normal,
                            initialCameraPosition: controller.cameraPosition!,
                            onMapCreated: (GoogleMapController controllermap) {
                              controller.complatercontroller!.complete(
                                controllermap,
                              );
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
