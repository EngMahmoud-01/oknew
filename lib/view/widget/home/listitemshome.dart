import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:oknew/controller/home_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/data/model/itemsmodel.dart';
import 'package:oknew/linkapi.dart';

class ListItemsHome extends GetView<HomeControllerImp> {
  ListItemsHome({super.key});
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        itemCount: controller.items.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Items(
            itemsmodel: itemsModel.fromJson(controller.items[index]),
          );
        },
      ),
    );
  }
}

class Items extends GetView<HomeControllerImp> {
  Items({super.key, required this.itemsmodel});
  final itemsModel itemsmodel;
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToPageProductDetails(itemsmodel);
      },
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Image.asset(
              "${AppLink.imagestaticItems}/${itemsmodel.itemsImage}",
              height: 100,
              width: 150,
              fit: BoxFit.fill,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColor.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            height: 120,
            width: 200,
          ),
          Positioned(
            left: 10,
            child: Text(
              "${itemsmodel.itemsName}",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
