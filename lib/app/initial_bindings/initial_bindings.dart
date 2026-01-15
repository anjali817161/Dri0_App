import 'package:dri0_app/app/modules/home/controller/home_controller.dart';
import 'package:dri0_app/app/modules/location/controller/location_controller.dart';
import 'package:get/get.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.put(MapController());
  }
}
