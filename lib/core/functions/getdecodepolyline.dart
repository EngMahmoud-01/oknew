import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

Future getPolyline(currentlat, currentlong, destlat, destlong) async {
  Set<Polyline> polylineset = {};
  List<LatLng> polylineco = [];
  PolylinePoints(apiKey: '');
  //ماعندك key
  //لهيك تاركينه فاضي بالرابط
  var url =
      "https://maps.googleapis.com/maps/api/directions/json?origin=$currentlat,$currentlong&destination=$destlat,$destlong&key=";
  var response = await http.post(Uri.parse(url));
  var responsebody = jsonDecode(response.body);

  var point = responsebody["routes"][0]["overview_polyline"]["points"];
  List<PointLatLng> result = PolylinePoints.decodePolyline(point);

  if (result.isNotEmpty) {
    result.forEach((PointLatLng pointlatlong) {
      polylineco.add(LatLng(pointlatlong.latitude, pointlatlong.longitude));
    });
    ;
  }
  Polyline polyline = Polyline(
    polylineId: PolylineId("Mahm"),
    color: Color(0xff3498db),
    width: 5,
    points: polylineco,
  );

  polylineset.add(polyline);

  return polylineset;
}
/*
اولا:هنا
طبعا فينا نشوف الرابط يلي موجود يلي فيه كمية بيانات على شكل Map

ثانيا:هنا
مناخد هالرابط ومنحوله لمعلومات مفهومة للdart 
عن طريق ال JsonDecode

ثالثا:هنا 
مناخد من ال Map 
عنصر ال points
وهو عنصر مشفر...نحوله لعنصر List 
على شكل PointLatLng

سيخرج لنا مجموعة من النقاط من lat و long
هذه المجموعة اذا منشوفهن عالخريطة رح يكونوا قريبين من بعض
منشان يشكلوا خط ازرق من عند الشب تبع التوصيل للزبون 

رابعا:هنا
نبدأ بوضع هذه النقاط داخل list
يلي هية polylineco

خامسا:هنا
لترجمة هذه النقاط وتشكيل شكل الخط
نحتاج لل Polyline
وطبعا سيطلب منا مجموعة النقاط وهي polylineco

سادسا: هنا
سنضيفها الى ال polylineset
ويجب ان يكون من نوع Set
ثم طبعا نقوم بال return 
*/