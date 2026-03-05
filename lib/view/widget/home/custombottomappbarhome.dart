import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/homescreen_controller.dart';
import 'package:oknew/view/widget/home/custombuttonappbar.dart';

class CustomBottomAppBarHome extends StatelessWidget {
  CustomBottomAppBarHome({super.key});

  Widget build(BuildContext context) {
    return GetBuilder<homeScreenControllerImp>(
      builder:
          (controller) => BottomAppBar(
            shape: CircularNotchedRectangle(),
            notchMargin: 10,
            child: Row(
              children: [
                ...List.generate(controller.listPage.length + 1, ((index) {
                  int i = index > 2 ? index - 1 : index;
                  return Row(
                    children: [
                      index == 2
                          ? Spacer()
                          : CustomButtonAppBar(
                            onPressed: () {
                              controller.changePage(i);
                            },
                            textbutton: controller.buttomappbar[i]['title'],
                            iconData: controller.buttomappbar[i]['icon'],
                            active: controller.indexPage == i ? true : false,
                          ),
                    ],
                  );
                })),
              ],
            ),
          ),
    );
  }
}
