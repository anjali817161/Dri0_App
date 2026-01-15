import 'package:dri0_app/app/services/controller/service_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServicesController());

    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Vendors')),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.vendors.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(controller.vendors[i]),
            trailing: const Icon(Icons.arrow_forward_ios,
                color: Color(0xFFC9A24D)),
          ),
        ),
      ),
    );
  }
}
