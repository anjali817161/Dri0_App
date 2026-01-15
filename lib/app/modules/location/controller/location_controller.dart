import 'dart:async';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapController extends GetxController {
  GoogleMapController? mapController;

  final userLocation = const LatLng(28.6139, 77.2090).obs;
  final vendorLocation = const LatLng(28.6200, 77.2150).obs;

  final markers = <Marker>{}.obs;
  final polylines = <Polyline>{}.obs;

  StreamSubscription<Position>? positionStream;

  @override
  void onInit() {
    super.onInit();
    startLiveLocation();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    updateMarkers();
  }

  /// 📍 LIVE USER LOCATION
  void startLiveLocation() async {
    await Geolocator.requestPermission();

    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      userLocation.value =
          LatLng(position.latitude, position.longitude);
      updateMarkers();
      moveCamera();
    });
  }

  /// 🧭 UPDATE MARKERS
  void updateMarkers() {
    markers.clear();

    markers.add(
      Marker(
        markerId: const MarkerId("user"),
        position: userLocation.value,
        infoWindow: const InfoWindow(title: "You"),
        icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure),
      ),
    );

    markers.add(
      Marker(
        markerId: const MarkerId("vendor"),
        position: vendorLocation.value,
        infoWindow: const InfoWindow(title: "Vendor"),
        icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange),
      ),
    );
  }

  /// 🎥 MOVE CAMERA
  void moveCamera() {
    mapController?.animateCamera(
      CameraUpdate.newLatLng(userLocation.value),
    );
  }

  @override
  void onClose() {
    positionStream?.cancel();
    super.onClose();
  }
}
