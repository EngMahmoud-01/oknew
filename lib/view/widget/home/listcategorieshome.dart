import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/home_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/functions/translatedatabase.dart';
import 'package:oknew/data/model/categoriesmodel.dart';
import 'package:oknew/linkapi.dart';

class ListCategoriesHome extends GetView<HomeControllerImp> {
  ListCategoriesHome({super.key});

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

class Categories extends GetView<HomeControllerImp> {
  Categories({super.key, required this.i, required this.categoriesModel});
  final CategoriesModel categoriesModel;
  final int i;
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToItems(
          controller.categories,
          i,
          categoriesModel.categoriesId!,
        );
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.thirdColor,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10),
            height: 70,
            width: 70,
            child: SvgPicture.network(
              "${AppLink.imagestaticCategories}/${categoriesModel.categoriesImage}",
              color: AppColor.secondColor,
            ),
          ),
          Text(
            "${translateDataBase(categoriesModel.categoriesNamaAr, categoriesModel.categoriesName)}",
            style: TextStyle(fontSize: 13, color: AppColor.black),
          ),
        ],
      ),
    );
  }
}
