import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:oknew/controller/myfavorite_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/functions/translatedatabase.dart';

import 'package:oknew/data/model/myfavoritemodel.dart';
import 'package:oknew/linkapi.dart';

class CustomListMyFavoriteItems extends GetView<MyFavoriteController> {
  final myFavoriteModel itemsmodel;

  CustomListMyFavoriteItems({super.key, required this.itemsmodel});
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // controller.goToPageProductDetails(itemsmodel);
      },
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Hero(
                tag: "${itemsmodel.itemsId}",
                child: Image.network(
                  AppLink.imagestaticItems + "/" + itemsmodel.itemsImage!,
                  height: 100,
                  fit: BoxFit.fill,
                ),
              ),

              Text(
                translateDataBase(itemsmodel.itemsNameAr, itemsmodel.itemsName),
                style: TextStyle(
                  color: AppColor.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text("Description For Laptop Here", textAlign: TextAlign.center),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${itemsmodel.itemsPrice}\$",
                    style: TextStyle(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: 'sans',
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Rating 4.5", textAlign: TextAlign.center),
                      Container(
                        alignment: Alignment.bottomCenter,
                        height: 22,
                        child: Row(
                          children: [
                            ...List.generate(
                              5,
                              (index) => Icon(Icons.star, size: 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      controller.deleteFromFavorite(
                        "${itemsmodel.favoriteId!}",
                      );
                    },
                    icon: Icon(Icons.delete_outline),
                    color: AppColor.primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
