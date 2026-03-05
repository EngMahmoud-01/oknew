import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/address/view_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:oknew/data/model/addressmodel.dart';

class view extends StatelessWidget {
  view({super.key});

  Widget build(BuildContext context) {
    Get.put(viewAddressController());
    return Scaffold(
      appBar: AppBar(title: Text("Addresses")),

      body: GetBuilder<viewAddressController>(
        builder:
            (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: Container(
                child: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return CardAddress(
                      addressmodel: controller.data[index],
                      onDelete: () {
                        controller.deleteAddress(
                          controller.data[index].addressId.toString(),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
      ),
    );
  }
}

class CardAddress extends StatelessWidget {
  final addressModel addressmodel;
  final void Function()? onDelete;
  CardAddress({super.key, required this.addressmodel, required this.onDelete});

  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        child: ListTile(
          title: Text("${addressmodel.addressName}"),
          subtitle: Text(
            "${addressmodel.addressCity}  ${addressmodel.addressStreet}",
          ),
          trailing: IconButton(
            onPressed: onDelete,
            icon: Icon(Icons.delete_outline),
          ),
        ),
      ),
    );
  }
}
