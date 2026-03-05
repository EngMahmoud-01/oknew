import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class ordersArchiveData {
  Crud crud;
  ordersArchiveData(this.crud);
  archiveData(String userid) async {
    var response = await crud.postData(AppLink.archive, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }

  ratingData(String ordersid, double rating, String comment) async {
    var response = await crud.postData(AppLink.rating, {
      "userid": ordersid,
      "comment": comment,
      "rating": rating,
    });
    return response.fold((l) => l, (r) => r);
  }
}
