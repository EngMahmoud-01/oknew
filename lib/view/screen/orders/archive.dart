import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/archive_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/view/widget/orders/cardorderarchivelist.dart';

class OrderArchiveView extends StatelessWidget {
  OrderArchiveView({super.key});

  Widget build(BuildContext context) {
    Get.put(ArchiveController);
    return Scaffold(
      appBar: AppBar(title: Text("Orders")),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<ArchiveController>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest!,
                widget: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    cardOrderArchiveList(listdata: controller.data[index]);
                  },
                ),
              ),
        ),
      ),
    );
  }
}
