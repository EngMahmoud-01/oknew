import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';

class Topcart extends StatelessWidget {
  Topcart({super.key, required this.title});
  final String title;
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 5),
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColor.thirdColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColor.primaryColor),
      ),
    );
  }
}
