import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class myFavoriteData {
  Crud crud;
  myFavoriteData(this.crud);
  getData(String id) async {
    var response = await crud.postData(AppLink.favoriteView, {'id': id});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String favoriteid) async {
    var response = await crud.postData(AppLink.deleteFromFavorite, {
      'id': favoriteid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
