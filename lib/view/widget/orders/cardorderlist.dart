import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:oknew/controller/pending_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/data/model/pendingmodel.dart';

class cardOrderList extends GetView<PendingController> {
  final orderModel listdata;
  cardOrderList({super.key, required this.listdata});
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Order Number: #${listdata.ordersId}",
                  style: TextStyle(fontSize: 20),
                ),
                Spacer(),
                // Text(listdata.ordersDatetime!),
                Text(
                  "${Jiffy.parse(listdata.ordersDatetime!).fromNow()}",
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Divider(),
            Text(
              "Order Type: ${controller.printOrderType("${listdata.ordersId}")}",
            ),
            Text("Order Price: ${listdata.ordersPrice}\$"),
            Text("Delivery Price: ${listdata.ordersPricedelivery}\$"),
            Text(
              "Payment Method: ${controller.printPaymentMethod("${listdata.ordersPaymentmethod}")}",
            ),
            Text(
              "Order Status: ${controller.printOrderStatus("${listdata.ordersStatus}")}",
            ),
            Divider(),
            Row(
              children: [
                Text(
                  "Total Price: ${listdata.ordersTotalprice}\$",
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                MaterialButton(
                  onPressed: () {
                    Get.toNamed(
                      AppRoute.details,
                      arguments: {"ordersmodel": listdata},
                    );
                  },
                  child: Text("Details"),
                  color: AppColor.thirdColor,
                  textColor: AppColor.secondColor,
                ),
                SizedBox(width: 10),
                if (listdata.ordersId == "0")
                  MaterialButton(
                    onPressed: () {
                      controller.deleteOrder(listdata.ordersId!);
                    },
                    child: Text("Delete"),
                    color: AppColor.thirdColor,
                    textColor: AppColor.secondColor,
                  ),
                if (listdata.ordersId == "3")
                  MaterialButton(
                    onPressed: () {
                      // controller.deleteOrder(listdata.ordersId!);
                      controller.goToPageTracking(listdata);
                    },
                    child: Text("Tracking"),
                    color: AppColor.thirdColor,
                    textColor: AppColor.secondColor,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
