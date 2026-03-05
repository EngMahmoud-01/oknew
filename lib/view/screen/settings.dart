import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/settings_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:url_launcher/url_launcher.dart';

class Settings extends StatelessWidget {
  Settings({super.key});

  Widget build(BuildContext context) {
    SettingsController controller = Get.put(SettingsController());
    return Container(
      child: ListView(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(height: Get.width / 3, color: AppColor.primaryColor),
              Positioned(
                top: Get.width / 3.9,
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey[100],
                    backgroundImage: AssetImage(AppImageAsset.avatar),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 100),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Card(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    title: Text("Location"),
                    onTap: () {
                      Get.toNamed(AppRoute.addressview);
                    },
                    trailing: Icon(Icons.location_on),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Orders"),
                    onTap: () {
                      Get.toNamed(AppRoute.pinding);
                    },
                    trailing: Icon(Icons.shopping_cart),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Orders Archieved"),
                    onTap: () {
                      Get.toNamed(AppRoute.archive);
                    },
                    trailing: Icon(Icons.shopping_cart_checkout_rounded),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("About Us"),
                    onTap: () {},
                    trailing: Icon(Icons.info),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Contact Us"),
                    onTap: () async {
                      await launchUrl(Uri.parse("+963 997882914"));
                    },
                    trailing: Icon(Icons.phone),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Logout"),
                    onTap: () {
                      controller.logout();
                    },
                    trailing: Icon(Icons.exit_to_app),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
