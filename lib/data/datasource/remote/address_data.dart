import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class AddressData {
  Crud crud;
  AddressData(this.crud);
  getData(String userid) async {
    var response = await crud.postData(AppLink.addressview, {'userid': userid});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String addressid) async {
    var response = await crud.postData(AppLink.addressdelete, {
      'addressid': addressid,
    });
    return response.fold((l) => l, (r) => r);
  }

  addData(
    String userid,
    String addressname,
    String city,
    String street,
    String lat,
    String long,
  ) async {
    var response = await crud.postData(AppLink.addressadd, {
      'userid': userid,
      'addressname': addressname,
      'city': city,
      'street': street,
      'lat': lat,
      'long': long,
    });
    return response.fold((l) => l, (r) => r);
  }

  editData(
    String userid,
    String addressname,
    String city,
    String street,
    String lat,
    String long,
  ) async {
    var response = await crud.postData(AppLink.addressedit, {
      'userid': userid,
      'addressname': addressname,
      'city': city,
      'street': street,
      'lat': lat,
      'long': long,
    });
    return response.fold((l) => l, (r) => r);
  }
}
