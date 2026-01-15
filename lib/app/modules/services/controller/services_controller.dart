import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  // Simple controller for services, can be expanded later
  var services = [
    {"title": "Dry\nClean", "icon": Icons.local_laundry_service},
    {"title": "Laundry", "icon": Icons.cleaning_services},
    {"title": "Press &\nIron", "icon": Icons.iron},
    {"title": "Car\nWash", "icon": Icons.local_car_wash},
    {"title": "Sofa\nClean", "icon": Icons.chair_alt},
  ].obs;
}
