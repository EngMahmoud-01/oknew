import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/productdetails_contorller.dart';
import 'package:oknew/core/constant/color.dart';

class subitems extends GetView<ProductDetailsControllerImp> {
  subitems({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          controller.subitems.length,
          (index) => Container(
            margin: EdgeInsets.only(right: 10),
            padding: EdgeInsets.only(bottom: 5),
            alignment: Alignment.center,
            height: 60,
            width: 90,
            decoration: BoxDecoration(
              color:
                  controller.subitems[index]['active'] == 1
                      ? AppColor.fourthgrey
                      : Colors.white,
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "${controller.subitems[index]['name']}",
              style: TextStyle(
                color:
                    controller.subitems[index]['active'] == 1
                        ? Colors.white
                        : AppColor.fourthgrey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
