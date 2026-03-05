import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);
  getData(String id, String userid) async {
    var response = await crud.postData(AppLink.items, {
      'id': id,
      'userid': userid,
    });
    return response.fold((l) => l, (r) => r);
  }

  searchData(String search) async {
    var response = await crud.postData(AppLink.search, {'search': search});
    return response.fold((l) => l, (r) => r);
  }
}
