import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';

class cardDeliveryType extends StatelessWidget {
  final String imagename;
  final String title;
  final bool isActive;
  cardDeliveryType({
    super.key,
    required this.imagename,
    required this.title,
    required this.isActive,
  });

  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        color: isActive == true ? AppColor.secondColor : null,
        border: Border.all(color: AppColor.secondColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagename,
            width: 80,
            color: isActive == true ? Colors.white : null,
          ),
          Text(
            title,
            style: TextStyle(
              color: isActive == true ? Colors.white : AppColor.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
