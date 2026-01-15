import 'package:get/get.dart';

class ProfileController extends GetxController {
  var userName = 'John Doe'.obs;
  var userEmail = 'john.doe@example.com'.obs;
  var userPhone = '+1 234 567 8900'.obs;
  var userAddress = '123 Main St, City, State'.obs;

  void updateProfile(String name, String email, String phone, String address) {
    userName.value = name;
    userEmail.value = email;
    userPhone.value = phone;
    userAddress.value = address;
  }
}
