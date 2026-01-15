import 'package:get/get.dart';

class VendorDetailController extends GetxController {
  final String vendorName;

  VendorDetailController(this.vendorName);

  var selectedTab = 0.obs;

  final tabs = ["Dry Clean", "Laundry", "Ironing", "Other"];

  final services = {
    "Dry Clean": [
      {"name": "Shirt", "price": 49},
      {"name": "Suit", "price": 299},
      {"name": "Jacket", "price": 199},
    ],
    "Laundry": [
      {"name": "Per Kg", "price": 89},
      {"name": "Bedsheet", "price": 129},
    ],
    "Ironing": [
      {"name": "Shirt / Pant", "price": 15},
      {"name": "Saree", "price": 49},
    ],
    "Other": [
      {"name": "Sofa Cleaning", "price": 499},
      {"name": "Car Wash", "price": 399},
    ],
  };

  void changeTab(int index) {
    selectedTab.value = index;
  }
}
