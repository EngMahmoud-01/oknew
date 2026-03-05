import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class DetailsData {
  Crud crud;
  DetailsData(this.crud);
  getData(String id) async {
    var response = await crud.postData(AppLink.details, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}
