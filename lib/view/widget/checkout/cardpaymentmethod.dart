import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';

class cardPaymentMethodCheckout extends StatelessWidget {
  final String title;
  final bool isActive;
  cardPaymentMethodCheckout({
    super.key,
    required this.title,
    required this.isActive,
  });
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isActive == true ? AppColor.secondColor : AppColor.thirdColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isActive == true ? Colors.white : AppColor.secondColor,
          height: 1,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
