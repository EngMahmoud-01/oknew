import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/favorite_controller.dart';
import 'package:oknew/controller/offers_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';
import 'package:oknew/core/functions/translatedatabase.dart';
import 'package:oknew/data/model/itemsmodel.dart';
import 'package:oknew/linkapi.dart';

class CustomListOffersItems extends GetView<OffersController> {
  final itemsModel itemsmodel;

  CustomListOffersItems({super.key, required this.itemsmodel});
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Card(
        child: Stack(
          children: [
            Padding(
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
                    translateDataBase(
                      itemsmodel.itemsNameAr,
                      itemsmodel.itemsName,
                    ),
                    style: TextStyle(
                      color: AppColor.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "Description For Laptop Here",
                    textAlign: TextAlign.center,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${itemsmodel.itemsPriceDiscount}\$",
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
                      GetBuilder<favoriteController>(
                        builder:
                            (controller) => IconButton(
                              onPressed: () {
                                if (controller.isFavorite[itemsmodel.itemsId] ==
                                    '1') {
                                  controller.setFavorite(
                                    itemsmodel.itemsId,
                                    '0',
                                  );
                                  controller.favoriteRemove(itemsmodel.itemsId);
                                } else {
                                  controller.setFavorite(
                                    itemsmodel.itemsId,
                                    '1',
                                  );
                                  controller.favoriteAdd(itemsmodel.itemsId);
                                }
                              },
                              icon: Icon(
                                controller.isFavorite[itemsmodel.itemsId] == '1'
                                    ? Icons.favorite
                                    : Icons.favorite_border_outlined,
                                color: AppColor.primaryColor,
                              ),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (itemsmodel.itemsDiscount != '0')
              Positioned(
                child: Image.asset(AppImageAsset.sale, width: 40),
                top: 4,
                left: 4,
              ),
          ],
        ),
      ),
    );
  }
}
