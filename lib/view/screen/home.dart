import 'package:cached_network_image/cached_network_image.dart';
import 'package:oknew/controller/home_controller.dart';
import 'package:oknew/core/class/handlingdataview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/data/model/itemsmodel.dart';
import 'package:oknew/linkapi.dart';
import 'package:oknew/view/widget/customappbar.dart';
import 'package:oknew/view/widget/home/customcardhome.dart';
import 'package:oknew/view/widget/home/customtitlehome.dart';
import 'package:oknew/view/widget/home/listcategorieshome.dart';
import 'package:oknew/view/widget/home/listitemshome.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controller = Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
      builder:
          (controller) => Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: ListView(
              children: [
                CustomAppBar(
                  titleappbar: "Find Product",
                  mycontroller: controller.search!,
                  onChange: (val) {
                    controller.checkSearch(val);
                  },
                  onPressedIconsearch: () {
                    controller.onSearchItems();
                  },
                  onPressedIconFav: () {
                    Get.toNamed(AppRoute.myfavorite);
                  },
                ),
                HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget:
                      !controller.isSearch == true
                          ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (controller.settingsdata.isEmpty)
                                CustomCardHome(
                                  title: "${controller.titleHomeCard}",
                                  subtitle: "${controller.bodyHomeCard}",
                                ),
                              CustomTitleHome(title: "Categories"),
                              ListCategoriesHome(),
                              CustomTitleHome(title: "Top Selling"),
                              ListItemsHome(),
                              CustomTitleHome(title: "SOME OFFERS"),
                              ListItemsHome(),
                            ],
                          )
                          : listItemsSearch(
                            listdatamodel: controller.listdatamodel,
                          ),
                ),
              ],
            ),
          ),
    );
  }
}

class listItemsSearch extends GetView<HomeControllerImp> {
  listItemsSearch({super.key, required this.listdatamodel});
  final List<itemsModel> listdatamodel;

  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: listdatamodel.length,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 20),
          child: InkWell(
            onTap: () {
              controller.goToPageProductDetails(listdatamodel[index]);
            },
            child: Card(
              child: Container(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(
                      child: CachedNetworkImage(
                        imageUrl:
                            "${AppLink.imagestatic}/${listdatamodel[index].itemsImage}",
                      ),
                    ),
                    Expanded(
                      child: ListTile(
                        title: Text("${listdatamodel[index].itemsName}"),
                        subtitle: Text("${listdatamodel[index].itemsCate}"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
