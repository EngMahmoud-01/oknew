import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:oknew/controller/favorite_controller.dart';
import 'package:oknew/controller/offers_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/screen/home.dart';
import 'package:oknew/view/widget/customappbar.dart';
import 'package:oknew/view/widget/items/customlistitems.dart';

class Offers extends StatelessWidget {
  Offers({super.key});

  Widget build(BuildContext context) {
    Get.put(OffersController());
    favoriteController controllerFav = Get.put(favoriteController());
    return GetBuilder<OffersController>(
      builder:
          (controller) => Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: ListView(
              children: [
                CustomAppBar(
                  titleappbar: "Find Product",
                  mycontroller: controller.search!,
                  onChange: (val) {
                    controller.checkSearch(val);
                  },
                  onPressedIconsearch: () {
                    controller.onSearchItems();
                  },
                  onPressedIconFav: () {
                    Get.toNamed(AppRoute.myfavorite);
                  },
                ),
                SizedBox(height: 10),
                controller.isSearch
                    ? HandlingDataView(
                      statusRequest: controller.statusRequest,
                      widget: ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.data.length,
                        itemBuilder:
                            (context, index) => CustomListItems(
                              itemsmodel: controller.data[index],
                            ),
                      ),
                    )
                    : listItemsSearch(listdatamodel: controller.data),
              ],
            ),
          ),
    );
  }
}
