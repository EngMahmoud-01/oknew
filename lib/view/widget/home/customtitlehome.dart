import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';

class CustomTitleHome extends StatelessWidget {
  CustomTitleHome({super.key, required this.title});
  final String title;
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          color: AppColor.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
