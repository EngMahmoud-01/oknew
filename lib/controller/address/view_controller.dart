import 'package:get/get.dart';
import 'package:oknew/core/class/statusrequest.dart';
import 'package:oknew/core/functions/handingdatacontroller.dart';
import 'package:oknew/core/services/services.dart';
import 'package:oknew/data/datasource/remote/address_data.dart';
import 'package:oknew/data/model/addressmodel.dart';

class viewAddressController extends GetxController {
  MyServices myServices = Get.find();
  AddressData? addressData;
  List<addressModel> data = [];

  late StatusRequest statusRequest;

  getData() async {
    statusRequest = StatusRequest.loading;
    var response = await addressData!.getData(
      myServices.sharedPreferences.getString('id')!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => addressModel.fromJson(e)));
        if (data.isEmpty) {
          statusRequest = StatusRequest.failure;
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  deleteAddress(String addressid) {
    addressData!.deleteData(addressid);
    data.removeWhere((element) => element.addressId == addressid);
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
