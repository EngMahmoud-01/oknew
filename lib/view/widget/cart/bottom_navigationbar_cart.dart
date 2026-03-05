import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/cart_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/widget/cart/buttoncart.dart';
import 'package:oknew/view/widget/cart/buttoncoupon.dart';

class BottomNavigationbarCart extends GetView<CartController> {
  BottomNavigationbarCart({
    super.key,
    required this.price,
    required this.discount,
    required this.totalprice,
    required this.couponcontroller,
    required this.onApplyCoupon,
    required this.shipping,
  });
  final String price;
  final String shipping;
  final Function()? onApplyCoupon;
  final TextEditingController couponcontroller;
  final String discount;
  final String totalprice;
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GetBuilder<CartController>(
            builder:
                (controller) =>
                    controller.couponname == null
                        ? Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  controller: couponcontroller,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    hintText: "Coupon Code",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                flex: 1,
                                child: Buttoncoupon(
                                  textbutton: "apply",
                                  onPressed: onApplyCoupon,
                                ),
                              ),
                            ],
                          ),
                        )
                        : Container(
                          child: Text(
                            "Coupon: ${controller.couponname}",
                            style: TextStyle(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
          ),
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.primaryColor, width: 1),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Price', style: TextStyle(fontSize: 16)),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(price, style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Discount', style: TextStyle(fontSize: 16)),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(discount, style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Shipping', style: TextStyle(fontSize: 16)),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(shipping, style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Total Price',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(totalprice, style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Buttoncart(
                  textbutton: "Order",
                  onPressed: () {
                    controller.goToPageCheckout();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
