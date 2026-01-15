import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedService = 'Dry Cleaning'.obs;

  void changeService(String service) {
    selectedService.value = service;
  }
}
