import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/address/adddetails_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/core/shared/custombottomauthpart2.dart';
import 'package:oknew/view/widget/auth/customtextformauth.dart';

class addAddressDetails extends StatelessWidget {
  addAddressDetails({super.key});

  Widget build(BuildContext context) {
    Get.put(AddAddressPartTwoCotroller());
    return Scaffold(
      appBar: AppBar(title: Text(" Add Address Details")),
      body: Container(
        child: GetBuilder<AddAddressPartTwoCotroller>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView(
                  children: [
                    CustomTextFormAuth(
                      hinttext: "Your City",
                      labeltext: "City",
                      iconData: Icons.location_city_rounded,
                      mycontroller: controller.city,
                      valid: (val) {},
                      isNumber: false,
                    ),
                    CustomTextFormAuth(
                      hinttext: "Your Street",
                      labeltext: "Street",
                      iconData: Icons.streetview,
                      mycontroller: controller.street,
                      valid: (val) {},
                      isNumber: false,
                    ),
                    CustomTextFormAuth(
                      hinttext: "Your Address",
                      labeltext: "Address",
                      iconData: Icons.location_history_rounded,
                      mycontroller: controller.addressname,
                      valid: (val) {},
                      isNumber: false,
                    ),
                    CustomButtomAuthPartTwo(
                      text: "Add",
                      onPressed: () {
                        controller.addAddress();
                      },
                    ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}
/*
انت تحتاج ل permision و API Key
وهذا يحتاج لكريديت كارد

ويمكنك سؤال chatgpy عن كيفية الحصول عليهم


*/