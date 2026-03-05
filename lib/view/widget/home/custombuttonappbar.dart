import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';

class CustomButtonAppBar extends StatelessWidget {
  final void Function()? onPressed;
  final String textbutton;
  final IconData iconData;

  bool active = false;
  CustomButtonAppBar({
    Key? key,
    required this.onPressed,
    required this.textbutton,
    required this.iconData,
    required active,
  }) : super(key: key);

  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            color: active == true ? AppColor.primaryColor : AppColor.secondgrey,
          ),
          Text(
            textbutton,
            style: TextStyle(
              color:
                  active == true ? AppColor.primaryColor : AppColor.secondgrey,
            ),
          ),
        ],
      ),
    );
  }
}
