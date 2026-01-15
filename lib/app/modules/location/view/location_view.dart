import 'package:dri0_app/app/modules/location/controller/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../theme/app_theme.dart';

class MapView extends StatelessWidget {
  const MapView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapController());

    return Scaffold(
      body: Stack(
        children: [

          /// 🗺 GOOGLE MAP
          Obx(
            () => GoogleMap(
              initialCameraPosition: CameraPosition(
                target: controller.userLocation.value,
                zoom: 15,
              ),
              onMapCreated: controller.onMapCreated,
              myLocationEnabled: true,
              markers: controller.markers.toSet(),
              polylines: controller.polylines.toSet(),
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
            ),
          ),

          /// 🔙 BACK BUTTON
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back,
                  color: AppColors.gold),
              onPressed: () => Get.back(),
            ),
          ),

          /// 📦 TRACKING INFO CARD
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: _TrackingInfoCard(),
          ),
        ],
      ),
    );
  }
}


class _TrackingInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.black.withOpacity(0.85),
        border: Border.all(color: AppColors.gold.withOpacity(0.6)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          /// 🔼 HANDLE
          Container(
            height: 4,
            width: 40,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          Row(
            children: const [
              Icon(Icons.delivery_dining),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Pickup partner is on the way",
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: const [
              Icon(Icons.timer, size: 18),
              SizedBox(width: 6),
              Text("ETA: 12 mins"),
              Spacer(),
              Text("2.1 km"),
            ],
          ),
        ],
      ),
    );
  }
}
