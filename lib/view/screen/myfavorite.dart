import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/myfavorite_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/widget/customappbar.dart';
import 'package:oknew/view/widget/myfavorite/customlistmyfavoriteitems.dart';

class Myfavorite extends StatelessWidget {
  Myfavorite({super.key});

  Widget build(BuildContext context) {
    Get.put(MyFavoriteController());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: GetBuilder<MyFavoriteController>(
          builder:
              (controller) => ListView(
                children: [
                  // CustomAppBar(
                  //   titleappbar: "Find Product",
                  //   onPressedIconsearch: () {},
                  //   onPressedIconFav: () {
                  //     Get.toNamed(AppRoute.myfavorite);
                  //   },
                  // ),
                  SizedBox(height: 20),
                  HandlingDataView(
                    statusRequest: controller.statusRequest!,
                    widget: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: controller.data.length,
                      itemBuilder: (context, index) {
                        return CustomListMyFavoriteItems(
                          itemsmodel: controller.data[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
        ),
      ),
    );
  }
}
