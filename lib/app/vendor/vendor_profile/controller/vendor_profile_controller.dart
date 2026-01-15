import 'package:get/get.dart';

class VendorProfileController extends GetxController {
  var vendorName = 'Vendor Name'.obs;
  var vendorEmail = 'vendor@example.com'.obs;
  var vendorPhone = '+1 234 567 8900'.obs;
  var vendorAddress = '123 Vendor St, City, State'.obs;

  void updateProfile(String name, String email, String phone, String address) {
    vendorName.value = name;
    vendorEmail.value = email;
    vendorPhone.value = phone;
    vendorAddress.value = address;
  }
}
