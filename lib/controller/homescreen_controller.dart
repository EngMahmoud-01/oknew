import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:oknew/view/screen/home.dart';
import 'package:oknew/view/screen/offers.dart';
import 'package:oknew/view/screen/settings.dart';

abstract class homeScreenController extends GetxController {
  changePage(int currentpage);
}

class homeScreenControllerImp extends homeScreenController {
  int indexPage = 0;
  List<Widget> listPage = [HomePage(), Settings(), Offers()];
  List buttomappbar = [
    {"title": 'Home', "icon": Icons.home},
    {"title": 'Settings', "icon": Icons.settings},
    {"title": 'Offers', "icon": Icons.discount},
    {"title": 'Notification', "icon": Icons.notifications_active},
  ];
  @override
  changePage(int currentpage) {
    currentpage = indexPage;
    update();
  }
}
