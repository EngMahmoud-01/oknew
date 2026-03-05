class AppLink {
  static const String server = "http://localhost/ecommerce";
  //=====================================Images================================
  static const String imagestatic = "http://localhost/ecommerce";
  static const String imagestaticCategories = "$imagestatic/categories";
  static const String imagestaticItems = "$imagestatic/items";
  //
  static const String test = "$server/test.php";

  // ================================= Auth ========================== //

  static const String signUp = "$server/auth/signup.php";
  static const String login = "$server/auth/login.php";
  static const String verifycodessignup = "$server/auth/verifycode.php";
  static const String resend = "$server/auth/resend.php";

  // ================================= ForgetPassword ========================== //

  static const String checkEmail = "$server/forgetpassword/checkemail.php";
  static const String resetPassword =
      "$server/forgetpassword/resetpassword.php";
  static const String verifycodeforgetpassword =
      "$server/forgetpassword/verifycode.php";

  // Home

  static const String homepage = "$server/home.php";
  //items
  static const String items = "$server/items/items.php";
  static const String search = "$server/items/search.php";
  //Favorite
  static const String favoriteAdd = "$server/favorite/add.php";
  static const String favoriteRemove = "$server/favorite/remove.php";
  static const String favoriteView = "$server/favorite/view.php";
  static const String deleteFromFavorite =
      "$server/cart/deletefromfavorite.php";
  //cart
  static const String cartview = "$server/cart/view.php";
  static const String cartdelete = "$server/cart/delete.php";
  static const String cartadd = "$server/cart/add.php";
  static const String cartcountitems = "$server/cart/countitems.php";
  //address
  static const String addressview = "$server/address/view.php";
  static const String addressdelete = "$server/address/delete.php";
  static const String addressadd = "$server/address/add.php";
  static const String addressedit = "$server/address/edit.php";
  //coupon
  static const String coupon = "$server/coupon/coupon.php";
  // checkout
  static const String checkout = "$server/orders/checkout.php";
  //orders
  static const String details = "$server/orders/details.php";
  static const String delete = "$server/orders/delete.php";
  static const String pending = "$server/orders/pending.php";
  static const String archive = "$server/orders/archive.php";
  //notification
  static const String notification = "$server/notification.php";
  //offers
  static const String offers = "$server/offers.php";
  //rating
  static const String rating = "$server/rating.php";
}
