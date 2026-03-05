import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/favorite_controller.dart';
import 'package:oknew/controller/items_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/data/model/itemsmodel.dart';
import 'package:oknew/view/screen/home.dart';
import 'package:oknew/view/widget/customappbar.dart';
import 'package:oknew/view/widget/items/customlistitems.dart';
import 'package:oknew/view/widget/items/listcategoriesitems.dart';

class items extends GetView<ItemsControllerImp> {
  items({super.key});

  Widget build(BuildContext context) {
    Get.put(ItemsControllerImp());
    favoriteController controllerFav = Get.put(favoriteController());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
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
            ListCategoriesItems(),
            GetBuilder<ItemsControllerImp>(
              builder:
                  (controller) => HandlingDataView(
                    statusRequest: controller.statusRequest,
                    widget:
                        !controller.isSearch == true
                            ? GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: controller.data.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.7,
                                  ),
                              itemBuilder: (BuildContext context, index) {
                                controllerFav.isFavorite[controller
                                        .data[index]['items_id']] =
                                    controller.data[index]['favorite'];
                                return CustomListItems(
                                  itemsmodel: itemsModel.fromJson(
                                    controller.data[index],
                                  ),
                                );
                              },
                            )
                            : listItemsSearch(
                              listdatamodel: controller.listdatamodel,
                            ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
