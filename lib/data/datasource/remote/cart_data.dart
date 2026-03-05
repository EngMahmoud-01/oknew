import 'package:oknew/core/class/crud.dart';
import 'package:oknew/linkapi.dart';

class CartData {
  Crud crud;
  CartData(this.crud);
  cartAdd(String usercartid, String itemscartid) async {
    var response = await crud.postData(AppLink.cartadd, {
      'userid': usercartid,
      'itemsid': itemscartid,
    });
    return response.fold((l) => l, (r) => r);
  }

  cartRemove(String usercartid, String itemscartid) async {
    var response = await crud.postData(AppLink.cartdelete, {
      'userid': usercartid,
      'itemsid': itemscartid,
    });
    return response.fold((l) => l, (r) => r);
  }

  cartCountItems(String usercartid, String itemscartid) async {
    var response = await crud.postData(AppLink.cartcountitems, {
      'userid': usercartid,
      'itemsid': itemscartid,
    });
    return response.fold((l) => l, (r) => r);
  }

  cartView(String usercartid) async {
    var response = await crud.postData(AppLink.cartview, {
      'userid': usercartid,
    });
    return response.fold((l) => l, (r) => r);
  }

  checkCoupon(String couponName) async {
    var response = await crud.postData(AppLink.cartview, {
      'couponname': couponName,
    });
    return response.fold((l) => l, (r) => r);
  }
}
