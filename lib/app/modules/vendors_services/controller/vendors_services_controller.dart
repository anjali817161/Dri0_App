import 'package:get/get.dart';

class ServiceVendorController extends GetxController {
  final String serviceName;

  ServiceVendorController(this.serviceName);

  var vendors = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadVendors();
  }

  void loadVendors() {
    // 🔥 Dummy data (API later)
    vendors.value = [
      {
        "name": "Gold Cleaners",
        "rating": 4.8,
        "distance": "1.2 km",
        "price": "₹199 onwards",
        "open": true,
      },
      {
        "name": "Royal Laundry",
        "rating": 4.6,
        "distance": "2.1 km",
        "price": "₹179 onwards",
        "open": true,
      },
      {
        "name": "Premium Wash",
        "rating": 4.7,
        "distance": "1.8 km",
        "price": "₹249 onwards",
        "open": false,
      },
    ];
  }
}
