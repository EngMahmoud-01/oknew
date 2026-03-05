import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/productdetails_contorller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/linkapi.dart';

class Toppageproductdetails extends GetView<ProductDetailsControllerImp> {
  Toppageproductdetails({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
        ),
        Positioned(
          top: 50.0,
          right: Get.width / 8,
          left: Get.width / 8,
          child: Hero(
            tag: "${controller.itemsmodel.itemsId}",
            child: Image.asset(
              AppLink.imagestaticItems +
                  "/" +
                  controller.itemsmodel.itemsImage!,
              height: 250,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    );
  }
}
