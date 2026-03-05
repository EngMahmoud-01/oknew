import 'package:oknew/controller/onboarding_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';
import 'package:oknew/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSliderOnBoarding extends GetView<OnBoardingControllerImp> {
  const CustomSliderOnBoarding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder:
          (context, index) => Column(
            children: [
              Image.network(
                onBoardingList[index].image!,
                // width: ,
                height: Get.width / 1.3,
                fit: BoxFit.fill,
              ),
              const SizedBox(height: 60),
              Text(
                onBoardingList[index].title!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: AppColor.black,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                child: Text(
                  onBoardingList[index].body!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    height: 2,
                    color: AppColor.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
