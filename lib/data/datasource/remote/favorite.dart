import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class FavoriteData {
  Crud crud;
  FavoriteData(this.crud);
  favoriteAdd(String userid, String itemsid) async {
    var response = await crud.postData(AppLink.favoriteAdd, {
      'userid': userid,
      'itemsid': itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  favoriteRemove(String userid, String itemsid) async {
    var response = await crud.postData(AppLink.favoriteRemove, {
      'userid': userid,
      'itemsid': itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
