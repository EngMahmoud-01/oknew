import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/checkout_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/view/widget/checkout/carddeliverytype.dart';
import 'package:oknew/view/widget/checkout/cardpaymentmethod.dart';
import 'package:oknew/view/widget/checkout/cardshippingaddress.dart';

class Checkout extends StatelessWidget {
  Checkout({super.key});

  Widget build(BuildContext contex) {
    CheckoutController controller = Get.put(CheckoutController());
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: MaterialButton(
          color: AppColor.primaryColor,
          textColor: Colors.white,
          onPressed: () {
            controller.checkout();
          },
          child: Text(
            "Checkout",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
      appBar: AppBar(title: Text("Title")),
      body: GetBuilder<CheckoutController>(
        builder: (controller) {
          return HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: Container(
              padding: EdgeInsets.all(10),
              child: ListView(
                children: [
                  Text(
                    "Choose Payement Method",
                    style: TextStyle(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      controller.choosePaymentMethod("0");
                    },
                    child: cardPaymentMethodCheckout(
                      title: "Cash on Delivery",
                      isActive: controller.paymentMethod == "0" ? true : false,
                    ),
                  ),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      controller.choosePaymentMethod("1");
                    },
                    child: cardPaymentMethodCheckout(
                      title: "Payment Cards",
                      isActive: controller.paymentMethod == "1" ? true : false,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Choose  Delivery Type",
                    style: TextStyle(
                      color: AppColor.secondColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          controller.chooseDeliveryType("0");
                        },
                        child: cardDeliveryType(
                          imagename: AppImageAsset.delivery,
                          title: "Delivery",
                          isActive:
                              controller.deliveryType == "0" ? true : false,
                        ),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          controller.chooseDeliveryType("1");
                        },
                        child: cardDeliveryType(
                          imagename: AppImageAsset.drivethrue,
                          title: "Drive Thrue",
                          isActive:
                              controller.deliveryType == "1" ? true : false,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  if (controller.deliveryType == "0")
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (controller.dataadress.isNotEmpty)
                          Text(
                            "Shipping Address",
                            style: TextStyle(
                              color: AppColor.secondColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        if (controller.dataadress.isEmpty)
                          InkWell(
                            onTap: () {
                              Get.toNamed(AppRoute.addressadd);
                            },
                            child: Container(
                              child: Center(
                                child: Text(
                                  "Please Add Shipping Address\n Click Here",
                                  style: TextStyle(
                                    color: AppColor.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        SizedBox(height: 20),
                        ...List.generate(
                          controller.dataadress.length,
                          (index) => InkWell(
                            onTap: () {
                              controller.chooseShipingAddress(
                                controller.dataadress[index].addressId
                                    .toString(),
                              );
                            },
                            child: cardShippingAddress(
                              title:
                                  "${controller.dataadress[index].addressName}",
                              subtitle:
                                  "${controller.dataadress[index].addressCity} ${controller.dataadress[index].addressStreet}",
                              isActive:
                                  controller.addressId ==
                                          controller.dataadress[index].addressId
                                      ? true
                                      : false,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
