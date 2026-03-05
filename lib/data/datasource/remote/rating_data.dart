import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class RatingAData {
  Crud crud;
  RatingAData(this.crud);
  addData(String itemsid, String userid, String note, int stars) async {
    var response = await crud.postData(AppLink.rating, {
      "itemsid": itemsid,
      "userid": userid,
      "note": note,
      "start": stars,
    });
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String itemsid, String userid) async {
    var response = await crud.postData(AppLink.rating, {
      "itemsid": itemsid,
      "userid": userid,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewData(String itemsid, String userid, String note, int stars) async {
    var response = await crud.postData(AppLink.rating, {
      "itemsid": itemsid,
      "userid": userid,
      "note": note,
      "start": stars,
    });
    return response.fold((l) => l, (r) => r);
  }
}
