import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.titleappbar,
    required this.onPressedIconsearch,
    required this.onPressedIconFav,
    required this.onChange,
    required this.mycontroller,
  });
  final String? titleappbar;
  final void Function()? onPressedIconsearch;
  final void Function()? onPressedIconFav;
  final void Function(String)? onChange;
  final TextEditingController mycontroller;
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              onChanged: onChange,
              controller: mycontroller,
              decoration: InputDecoration(
                prefixIcon: IconButton(
                  onPressed: onPressedIconsearch,
                  icon: Icon(Icons.search),
                ),
                hintText: titleappbar,
                hintStyle: TextStyle(fontSize: 18),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          SizedBox(width: 10),

          SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            width: 60,
            padding: EdgeInsets.symmetric(vertical: 8),
            child: IconButton(
              onPressed: onPressedIconFav,
              icon: Icon(
                Icons.favorite_border_outlined,
                size: 30,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
