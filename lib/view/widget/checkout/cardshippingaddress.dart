import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';

class cardShippingAddress extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isActive;
  cardShippingAddress({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isActive,
  });

  Widget build(BuildContext context) {
    return Card(
      color: isActive == true ? AppColor.primaryColor : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : null,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: isActive ? Colors.white : null,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
