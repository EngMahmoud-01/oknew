import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class PendingData {
  Crud crud;
  PendingData(this.crud);
  getData(String userid) async {
    var response = await crud.postData(AppLink.pending, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String ordersid) async {
    var response = await crud.postData(AppLink.delete, {"ordersid": ordersid});
    return response.fold((l) => l, (r) => r);
  }
}
