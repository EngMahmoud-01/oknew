import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/items_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/functions/translatedatabase.dart';
import 'package:oknew/data/model/categoriesmodel.dart';
import 'package:oknew/data/model/itemsmodel.dart';

class ListCategoriesItems extends GetView<ItemsControllerImp> {
  ListCategoriesItems({super.key});

  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return SizedBox(width: 10);
        },
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          return Categories(
            i: index,
            categoriesModel: CategoriesModel.fromJson(
              controller.categories[index],
            ),
          );
        },
      ),
    );
  }
}

class Categories extends GetView<ItemsControllerImp> {
  Categories({super.key, required this.i, required this.categoriesModel});
  final CategoriesModel categoriesModel;
  final int i;
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // controller.goToItems(controller.categories, i);
        controller.changeCate(i, categoriesModel.categoriesId!);
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder:
                (controller) => Container(
                  padding: EdgeInsets.only(bottom: 7, right: 10, left: 10),
                  decoration:
                      controller.selectedcate == i
                          ? BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                width: 3,
                                color: AppColor.primaryColor,
                              ),
                            ),
                          )
                          : null,
                  child: Text(
                    "${translateDataBase(categoriesModel.categoriesNamaAr, categoriesModel.categoriesName)}",
                    style: TextStyle(fontSize: 20, color: AppColor.secondgrey),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
