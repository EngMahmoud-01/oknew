import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/pending_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/view/widget/orders/cardorderlist.dart';

class Pinding extends StatelessWidget {
  Pinding({super.key});
  Widget build(BuildContext context) {
    Get.put(PendingController());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<PendingController>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest!,
                widget: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    cardOrderList(listdata: controller.data[index]);
                  },
                ),
              ),
        ),
      ),
    );
  }
}
