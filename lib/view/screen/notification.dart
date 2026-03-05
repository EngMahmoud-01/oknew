import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:oknew/controller/notification_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';

class Notification extends StatelessWidget {
  Notification({super.key});

  Widget build(BuildContext context) {
    NotificationController controller = Get.put(NotificationController());
    return Container(
      child: GetBuilder<NotificationController>(
        builder:
            (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: EdgeInsets.all(10),
                child: ListView(
                  children: [
                    Center(
                      child: Text(
                        "Notification",
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ...List.generate(
                      controller.data.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: Stack(
                          children: [
                            ListTile(
                              title: Text(
                                "${controller.data[index]["notification_title"]}",
                              ),
                              subtitle: Text(
                                "${controller.data[index]["notification_body"]}",
                              ),
                            ),
                            Positioned(
                              right: 5,
                              child: Text(
                                "${Jiffy.parse(controller.data[index]["notification_datetime"]).fromNow()}",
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
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
