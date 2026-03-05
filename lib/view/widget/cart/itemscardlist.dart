// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:oknew/linkapi.dart';

class Itemscardlist extends StatelessWidget {
  Itemscardlist({
    super.key,
    required this.name,
    required this.price,
    required this.count,
    required this.imagename,
    required this.onAdd,
    required this.onRemove,
  });
  final String name;
  final String price;
  final String count;
  final String imagename;
  final void Function()? onAdd;
  final void Function()? onRemove;
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        child: Row(
          children: [
            Expanded(
              child: CachedNetworkImage(
                height: 80,
                imageUrl: " ${AppLink.imagestaticItems}/$imagename",
              ),
              flex: 2,
            ),
            Expanded(
              child: ListTile(
                title: Text(name, style: TextStyle(fontSize: 15)),
                subtitle: Text(
                  price,
                  style: TextStyle(color: AppColor.primaryColor),
                ),
              ),
              flex: 3,
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 35,
                    child: IconButton(onPressed: () {}, icon: Icon(Icons.add)),
                  ),
                  Container(
                    height: 30,
                    child: Text(count, style: TextStyle(fontFamily: "sans")),
                  ),
                  Container(
                    height: 25,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.remove),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
