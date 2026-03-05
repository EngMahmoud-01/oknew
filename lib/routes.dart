import 'package:oknew/core/constant/routes.dart';
import 'package:oknew/core/middleware/mymiddleware.dart';
import 'package:oknew/view/screen/address/add.dart';
import 'package:oknew/view/screen/address/adddetails.dart';
import 'package:oknew/view/screen/address/view.dart';

import 'package:oknew/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:oknew/view/screen/auth/login.dart';
import 'package:oknew/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:oknew/view/screen/auth/signup.dart';
import 'package:oknew/view/screen/auth/forgetpassword/success_resetpassword.dart';
import 'package:oknew/view/screen/auth/success_signup.dart';
import 'package:oknew/view/screen/auth/forgetpassword/verifycode.dart';
import 'package:oknew/view/screen/auth/verifycodesignup.dart';
import 'package:oknew/view/screen/cart.dart';
import 'package:oknew/view/screen/checkout.dart';

import 'package:oknew/view/screen/homescreen.dart';
import 'package:oknew/view/screen/items.dart';
import 'package:oknew/view/screen/language.dart';
import 'package:oknew/view/screen/myfavorite.dart';
import 'package:oknew/view/screen/onboarding.dart';
import 'package:get/get.dart';
import 'package:oknew/view/screen/orders/archive.dart';
import 'package:oknew/view/screen/orders/pinding.dart';
import 'package:oknew/view/screen/productdetails.dart';
import 'package:oknew/view/widget/orders/details.dart';
import 'package:oknew/view/widget/orders/ordertracking.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(
    name: "/",
    page: () => const Language(),
    middlewares: [MyMiddleWare()],
  ),
  // GetPage(name: "/", page: () => Test()),
  //  Auth
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.signUp, page: () => const SignUp()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(
    name: AppRoute.successResetpassword,
    page: () => const SuccessResetPassword(),
  ),
  GetPage(name: AppRoute.successSignUp, page: () => const SuccessSignUp()),
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(
    name: AppRoute.verfiyCodeSignUp,
    page: () => const VerfiyCodeSignUp(),
  ),
  //homepage
  GetPage(name: AppRoute.homepage, page: () => Homescreen()),
  //items
  GetPage(name: AppRoute.items, page: () => items()),
  //product details
  GetPage(name: AppRoute.productdetails, page: () => Productdetails()),
  //Favorite page
  GetPage(name: AppRoute.myfavorite, page: () => Myfavorite()),
  //cart page
  GetPage(name: AppRoute.cart, page: () => cart()),
  //address
  GetPage(name: AppRoute.addressview, page: () => view()),
  GetPage(name: AppRoute.addressadd, page: () => addAddress()),
  GetPage(name: AppRoute.addressaddparttwo, page: () => addAddressDetails()),
  GetPage(name: AppRoute.checkout, page: () => Checkout()),
  //orders
  GetPage(name: AppRoute.pinding, page: () => Pinding()),
  GetPage(name: AppRoute.archive, page: () => OrderArchiveView()),
  GetPage(name: AppRoute.details, page: () => Details()),
  //tracking
  GetPage(name: AppRoute.tracking, page: () => ordersTracking()),
];
