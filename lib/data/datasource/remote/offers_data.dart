import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class OffersData {
  Crud crud;
  OffersData(this.crud);
  getData() async {
    var response = await crud.postData(AppLink.offers, {});
    return response.fold((l) => l, (r) => r);
  }

  searchData(String search) async {
    var response = await crud.postData(AppLink.search, {'search': search});
    return response.fold((l) => l, (r) => r);
  }
}
