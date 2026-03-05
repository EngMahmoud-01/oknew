import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class CheckoutData {
  Crud crud;
  CheckoutData(this.crud);
  checkoutData(Map data) async {
    var response = await crud.postData(AppLink.checkout, data);
    return response.fold((l) => l, (r) => r);
  }
}
