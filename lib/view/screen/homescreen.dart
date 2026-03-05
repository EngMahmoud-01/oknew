import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/homescreen_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/widget/home/custombottomappbarhome.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  Widget build(BuildContext context) {
    Get.put(homeScreenControllerImp());
    return GetBuilder<homeScreenControllerImp>(
      builder:
          (controller) => Scaffold(
            floatingActionButton: FloatingActionButton(
              backgroundColor: AppColor.primaryColor,
              onPressed: () {
                Get.toNamed(AppRoute.cart);
              },
              child: Icon(Icons.shopping_basket_outlined),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: CustomBottomAppBarHome(),
            body: WillPopScope(
              child: controller.listPage.elementAt(controller.indexPage),
              onWillPop: () {
                Get.defaultDialog(
                  title: "Warning",
                  titleStyle: TextStyle(
                    color: AppColor.thirdColor,
                    fontWeight: FontWeight.bold,
                  ),
                  middleText: "Do You Want To Exit?",
                  onConfirm: () {
                    exit(0);
                  },
                  onCancel: () {},
                  cancelTextColor: AppColor.secondColor,
                  confirmTextColor: AppColor.secondColor,
                  buttonColor: AppColor.thirdColor,
                );
                return Future.value(false);
              },
            ),
          ),
    );
  }
}
