import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oknew/controller/archive_controller.dart';
import 'package:oknew/core/constant/color.dart';
import 'package:oknew/core/constant/imgaeasset.dart';
import 'package:rating_dialog/rating_dialog.dart';

void showDialogRating(BuildContext context, String ordersid) {
  showDialog(
    context: context,
    barrierDismissible: true, // set to false if you want to force a rating
    builder:
        (context) => RatingDialog(
          initialRating: 1.0,
          // your app's name?
          title: Text(
            'Mahmoud App',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          // encourage your user to leave a high rating?
          message: Text(
            'Tap a star to set your rating. Add more description here if you want.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15),
          ),
          // your app's logo?
          image: Image.asset(AppImageAsset.logo, width: 200, height: 200),
          submitButtonText: 'Submit',
          submitButtonTextStyle: TextStyle(
            color: AppColor.primaryColor,
            fontWeight: FontWeight.bold,
          ),
          commentHint: 'Write Your Comment',
          onCancelled: () => print('cancelled'),
          onSubmitted: (response) {
            ArchiveController controller = Get.find();
            controller.submitRating(
              ordersid,
              response.rating,
              response.comment,
            );
          },
        ),
  );
}
