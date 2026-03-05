import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/productdetails_contorller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/widget/priceandcount/priceandcount.dart';
import 'package:oknew/view/widget/priceandcount/toppageproductdetails.dart';

class Productdetails extends StatelessWidget {
  Productdetails({super.key});

  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller = Get.put(
      ProductDetailsControllerImp(),
    );
    return Scaffold(
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        height: 40,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          color: AppColor.primaryColor,
          onPressed: () {
            Get.toNamed(AppRoute.cart);
          },
          child: Text(
            "Go To Cart",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: GetBuilder<ProductDetailsControllerImp>(
        builder:
            (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: Container(
                child: ListView(
                  children: [
                    Toppageproductdetails(),
                    SizedBox(height: 100),
                    Container(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${controller.itemsmodel.itemsName}",
                            style: Theme.of(context).textTheme.headlineLarge!
                                .copyWith(color: AppColor.fourthgrey),
                          ),
                          PriceAndCount(
                            onAdd: () {
                              controller.addcount();
                            },
                            onRemove: () {
                              controller.deletecount();
                            },
                            count: controller.countItems,
                            price: controller.itemsmodel.itemsPriceDiscount,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "${controller.itemsmodel.itemsDesc} ${controller.itemsmodel.itemsDesc} ${controller.itemsmodel.itemsDesc} ${controller.itemsmodel.itemsDesc} ${controller.itemsmodel.itemsDesc} ${controller.itemsmodel.itemsDesc}",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
