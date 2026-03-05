import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/home_controller.dart';
import 'package:oknew/core/constant/color.dart';

class CustomCardHome extends GetView<HomeControllerImp> {
  const CustomCardHome({
    super.key,
    required this.title,
    required this.subtitle,
  });
  final String title;
  final String subtitle;
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: Stack(
        children: [
          Container(
            alignment: Alignment.center,
            height: 150,
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              title: Text(
                title,
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              subtitle: Text(
                subtitle,
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
            ),
          ),
          Positioned(
            top: -20,
            right: controller.lang == 'en' ? -20 : null,
            left: controller.lang == 'ar' ? -20 : null,
            child: Container(
              height: 160,
              width: 160,
              decoration: BoxDecoration(
                color: AppColor.secondColor,
                borderRadius: BorderRadius.circular(160),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
