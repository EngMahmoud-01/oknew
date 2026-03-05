import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/cart_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/view/widget/cart/bottom_navigationbar_cart.dart';
import 'package:oknew/view/widget/cart/itemscardlist.dart';
import 'package:oknew/view/widget/cart/topcart.dart';

class cart extends StatelessWidget {
  cart({super.key});

  Widget build(BuildContext context) {
    CartController cartController = Get.put(CartController());
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColor.primaryColor),
        title: Text(
          "My Cart",
          style: TextStyle(
            color: AppColor.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.grey[50],
      ),
      bottomNavigationBar: GetBuilder<CartController>(
        builder:
            (cartController) => BottomNavigationbarCart(
              price: '${cartController.priceorders}\$',
              discount: '${cartController.discountcoupon}',
              totalprice: '${cartController.getTotalPrice()}\$',
              couponcontroller: cartController.couponcontroller,
              shipping: '50\$',
              onApplyCoupon: () {
                cartController.checkcoupon();
              },
            ),
      ),
      body: GetBuilder<CartController>(
        builder:
            (controller) => HandlingDataView(
              statusRequest: controller.statusRequest!,
              widget: ListView(
                children: [
                  SizedBox(height: 10),
                  Topcart(
                    title:
                        'You Have ${cartController.totalcountprice} Items In Your List',
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        ...List.generate(
                          cartController.data.length,
                          (index) => Itemscardlist(
                            name: "${cartController.data[index].itemsName}",
                            imagename:
                                "${cartController.data[index].itemsImage}",
                            price: '${cartController.data[index].itemsPrice}\$',
                            count: '${cartController.data[index].itemscount}',
                            onAdd: () async {
                              await cartController.add(
                                cartController.data[index].itemsId,
                              );
                              cartController.refreshpage();
                            },
                            onRemove: () async {
                              await cartController.delete(
                                cartController.data[index].itemsId,
                              );
                              cartController.refreshpage();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
