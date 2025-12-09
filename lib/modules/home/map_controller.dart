import 'dart:async';

import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';

class MapControllerX extends GetxController {
  final currentPosition = Rxn<Position>();
  final currentLatLng = Rxn<LatLng>();
  final selectedLatLng = Rxn<LatLng>();
  final isTracking = false.obs;

  StreamSubscription<Position>? _positionStreamSub;

  Future<void> checkPermissions() async {
    // Compatibility shim: prefer using permission_handler for user-friendly flows
    final status = await Permission.location.status;
    if (status.isDenied) {
      await Permission.location.request();
    }
    // If permanently denied, caller should handle by showing settings dialog
  }

  /// Request location permission and return the [PermissionStatus]
  Future<PermissionStatus> requestPermission() async {
    final status = await Permission.location.status;
    if (status.isGranted) return status;
    final result = await Permission.location.request();
    return result;
  }

  Future<void> getCurrent(
      {LocationAccuracy accuracy = LocationAccuracy.high}) async {
    try {
      final pos =
          await Geolocator.getCurrentPosition(desiredAccuracy: accuracy);
      currentPosition.value = pos;
      currentLatLng.value = LatLng(pos.latitude, pos.longitude);
    } catch (e) {
      // ignore errors for now
    }
  }

  void startLiveTracking(
      {LocationAccuracy accuracy = LocationAccuracy.best}) async {
    if (isTracking.value) return;
    isTracking.value = true;
    // Ensure permission requested; caller should have validated but double-check
    final perm = await requestPermission();
    if (!perm.isGranted) {
      isTracking.value = false;
      return;
    }
    _positionStreamSub = Geolocator.getPositionStream(
      locationSettings: LocationSettings(accuracy: accuracy, distanceFilter: 5),
    ).listen((pos) {
      currentPosition.value = pos;
      currentLatLng.value = LatLng(pos.latitude, pos.longitude);
    });
  }

  void stopLiveTracking() {
    _positionStreamSub?.cancel();
    _positionStreamSub = null;
    isTracking.value = false;
  }

  /// Set a user-selected location (e.g. from map tap)
  void setSelectedLatLng(LatLng? latlng) {
    selectedLatLng.value = latlng;
  }

  /// Clear any selected location
  void clearSelected() {
    selectedLatLng.value = null;
  }

  /// Try to get a quick (network-like) position and a high-accuracy (GPS) position,
  /// compare their accuracy and return detailed results.
  ///
  /// Returns a map with keys: 'low', 'high', 'best', 'distance' (meters).
  Future<Map<String, dynamic>?> getBestPosition(
      {int timeoutSeconds = 8}) async {
    // Ensure we have permission first
    final perm = await requestPermission();
    if (!perm.isGranted) return null;

    Position? lowPos;
    Position? highPos;

    try {
      lowPos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);
    } catch (_) {
      lowPos = null;
    }

    try {
      highPos = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high)
          .timeout(Duration(seconds: timeoutSeconds));
    } catch (_) {
      highPos = null;
    }

    double? distance;
    if (lowPos != null && highPos != null) {
      distance = Geolocator.distanceBetween(
        lowPos.latitude,
        lowPos.longitude,
        highPos.latitude,
        highPos.longitude,
      );
    }

    // Choose best by smaller accuracy when available
    Position? best = highPos;
    if (lowPos != null && highPos != null) {
      if (lowPos.accuracy < highPos.accuracy) {
        best = lowPos;
      }
    } else if (lowPos != null && highPos == null) {
      best = lowPos;
    }

    if (best != null) {
      currentPosition.value = best;
      currentLatLng.value = LatLng(best.latitude, best.longitude);
    }

    Map<String, dynamic>? serializePos(Position? p) {
      if (p == null) return null;
      return {
        'lat': p.latitude,
        'lng': p.longitude,
        'accuracy': p.accuracy,
        'timestamp': p.timestamp.toIso8601String(),
      };
    }

    return {
      'low': serializePos(lowPos),
      'high': serializePos(highPos),
      'best': serializePos(best),
      'distance': distance,
    };
  }

  @override
  void onClose() {
    stopLiveTracking();
    super.onClose();
  }
}
