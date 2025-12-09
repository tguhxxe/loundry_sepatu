import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'map_controller.dart';

class MapView extends StatefulWidget {
  const MapView({Key? key}) : super(key: key);

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  MapController? _mapController;
  LatLng? _lastCenter;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void dispose() {
    // nothing to dispose on MapController
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(MapControllerX());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta & Lokasi'),
        actions: [
          IconButton(
            tooltip: 'Center & Refresh map',
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // recreate controller to force tile refresh and recenters map
              setState(() {
                _mapController = MapController();
              });
              if (_lastCenter != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  try {
                    _mapController?.move(_lastCenter!, 15.0);
                  } catch (_) {}
                });
              }
            },
          ),
          IconButton(
            tooltip: 'Center pada lokasi saya',
            icon: const Icon(Icons.my_location),
            onPressed: () {
              if (_lastCenter != null) {
                try {
                  _mapController?.move(_lastCenter!, 15.0);
                } catch (_) {}
              } else {
                Get.snackbar('Peta', 'Lokasi belum tersedia');
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final center = c.currentLatLng.value ??
                  LatLng(-6.200000, 106.816666); // Jakarta default
              // Move the visible map only when center actually changes to avoid
              // forcing unnecessary map rebuilds. Use a post-frame callback
              // so this runs after the FlutterMap has built.
              if (_lastCenter == null ||
                  _lastCenter!.latitude != center.latitude ||
                  _lastCenter!.longitude != center.longitude) {
                _lastCenter = center;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  try {
                    _mapController?.move(center, 15.0);
                  } catch (_) {
                    // ignore if mapController not ready yet
                  }
                });
              }
              return FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  center: center,
                  zoom: 15.0,
                  onTap: (tapPosition, latlng) {
                    // set selected location when user taps on the map
                    c.setSelectedLatLng(
                        LatLng(latlng.latitude, latlng.longitude));
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                    subdomains: const ['a', 'b', 'c'],
                    userAgentPackageName: 'com.example.loundry_sepatu',
                  ),
                  MarkerLayer(
                    markers: [
                      // current device location marker (blue)
                      Marker(
                        width: 80,
                        height: 80,
                        point: center,
                        builder: (ctx) => const Icon(Icons.my_location,
                            color: Colors.blue, size: 36),
                      ),
                      // selected location marker (red) if user tapped
                      if (c.selectedLatLng.value != null)
                        Marker(
                          width: 80,
                          height: 80,
                          point: c.selectedLatLng.value!,
                          builder: (ctx) => const Icon(Icons.location_on,
                              color: Colors.red, size: 40),
                        ),
                    ],
                  ),
                ],
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Obx(() {
                  final pos = c.currentPosition.value;
                  return Text(pos == null
                      ? 'Lokasi: belum tersedia'
                      : 'Lat: ${pos.latitude.toStringAsFixed(6)}, Lng: ${pos.longitude.toStringAsFixed(6)}');
                }),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final perm = await c.requestPermission();
                          if (perm.isGranted) {
                            await c.getCurrent(accuracy: LocationAccuracy.low);
                          } else if (perm.isPermanentlyDenied) {
                            await Get.dialog(AlertDialog(
                              title: const Text('Izin Lokasi Diperlukan'),
                              content: const Text(
                                  'Aplikasi membutuhkan akses lokasi. Buka pengaturan untuk memberikan izin.'),
                              actions: [
                                TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text('Batal')),
                                TextButton(
                                  onPressed: () async {
                                    Get.back();
                                    await openAppSettings();
                                  },
                                  child: const Text('Buka Pengaturan'),
                                ),
                              ],
                            ));
                          } else {
                            Get.snackbar('Izin lokasi', 'Izin lokasi ditolak');
                          }
                        },
                        child: const Text('Network Location'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final perm = await c.requestPermission();
                          if (perm.isGranted) {
                            await c.getCurrent(accuracy: LocationAccuracy.high);
                          } else if (perm.isPermanentlyDenied) {
                            await Get.dialog(AlertDialog(
                              title: const Text('Izin Lokasi Diperlukan'),
                              content: const Text(
                                  'Aplikasi membutuhkan akses lokasi. Buka pengaturan untuk memberikan izin.'),
                              actions: [
                                TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text('Batal')),
                                TextButton(
                                  onPressed: () async {
                                    Get.back();
                                    await openAppSettings();
                                  },
                                  child: const Text('Buka Pengaturan'),
                                ),
                              ],
                            ));
                          } else {
                            Get.snackbar('Izin lokasi', 'Izin lokasi ditolak');
                          }
                        },
                        child: const Text('GPS Location'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Obx(() {
                  final tracking = c.isTracking.value;
                  return ElevatedButton(
                    onPressed: () async {
                      if (tracking) {
                        c.stopLiveTracking();
                        return;
                      }
                      final perm = await c.requestPermission();
                      if (perm.isGranted) {
                        c.startLiveTracking();
                      } else if (perm.isPermanentlyDenied) {
                        await Get.dialog(AlertDialog(
                          title: const Text('Izin Lokasi Diperlukan'),
                          content: const Text(
                              'Aplikasi membutuhkan akses lokasi. Buka pengaturan untuk memberikan izin.'),
                          actions: [
                            TextButton(
                                onPressed: () => Get.back(),
                                child: const Text('Batal')),
                            TextButton(
                              onPressed: () async {
                                Get.back();
                                await openAppSettings();
                              },
                              child: const Text('Buka Pengaturan'),
                            ),
                          ],
                        ));
                      } else {
                        Get.snackbar('Izin lokasi', 'Izin lokasi ditolak');
                      }
                    },
                    child: Text(tracking
                        ? 'Stop Live Location'
                        : 'Start Live Location'),
                  );
                }),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  icon: const Icon(Icons.shuffle),
                  label: const Text('Dapatkan Lokasi Terbaik'),
                  onPressed: () async {
                    final res = await c.getBestPosition(timeoutSeconds: 6);
                    if (res == null) {
                      Get.snackbar('Lokasi', 'Izin lokasi tidak diberikan');
                      return;
                    }

                    final low = res['low'] as Map<String, dynamic>?;
                    final high = res['high'] as Map<String, dynamic>?;
                    final best = res['best'] as Map<String, dynamic>?;
                    final distance = res['distance'] as double?;

                    Get.dialog(AlertDialog(
                      title: const Text('Hasil Perbandingan Lokasi'),
                      content: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (low != null) ...[
                              const Text('Network (low):'),
                              Text('  Lat: ${low['lat']}, Lng: ${low['lng']}'),
                              Text('  Akurasi: ${low['accuracy']} m'),
                              Text('  Waktu: ${low['timestamp'] ?? '-'}'),
                              const SizedBox(height: 8),
                            ],
                            if (high != null) ...[
                              const Text('GPS (high):'),
                              Text(
                                  '  Lat: ${high['lat']}, Lng: ${high['lng']}'),
                              Text('  Akurasi: ${high['accuracy']} m'),
                              Text('  Waktu: ${high['timestamp'] ?? '-'}'),
                              const SizedBox(height: 8),
                            ],
                            if (best != null) ...[
                              const Text('Terpilih (best):'),
                              Text(
                                  '  Lat: ${best['lat']}, Lng: ${best['lng']}'),
                              Text('  Akurasi: ${best['accuracy']} m'),
                              Text('  Waktu: ${best['timestamp'] ?? '-'}'),
                              const SizedBox(height: 8),
                            ],
                            if (distance != null)
                              Text(
                                  'Jarak antara low & high: ${distance.toStringAsFixed(1)} m'),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Tutup'))
                      ],
                    ));
                  },
                ),
                const SizedBox(height: 8),
                Obx(() {
                  final sel = c.selectedLatLng.value;
                  if (sel == null) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Builder(builder: (_) {
                        final posNow = c.currentPosition.value;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                'Lokasi terpilih: ${sel.latitude.toStringAsFixed(6)}, ${sel.longitude.toStringAsFixed(6)}'),
                            const SizedBox(height: 6),
                            if (posNow != null) ...[
                              Text(
                                  'Akurasi: ${posNow.accuracy.toStringAsFixed(1)} m'),
                              Text(
                                  'Waktu: ${posNow.timestamp.toLocal().toString().split(".")[0]}'),
                            ] else ...[
                              const Text('Akurasi: -'),
                              const Text('Waktu: -'),
                            ],
                          ],
                        );
                      }),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.check),
                              label: const Text('Konfirmasi Lokasi'),
                              onPressed: () async {
                                // Saat konfirmasi, sertakan accuracy & timestamp jika tersedia.
                                Position? pos = c.currentPosition.value;
                                if (pos == null) {
                                  final perm = await c.requestPermission();
                                  if (perm.isGranted) {
                                    await c.getCurrent(
                                        accuracy: LocationAccuracy.high);
                                    pos = c.currentPosition.value;
                                  }
                                }

                                final result = {
                                  'lat': sel.latitude,
                                  'lng': sel.longitude,
                                  'accuracy': pos?.accuracy,
                                  'timestamp': pos != null
                                      ? pos.timestamp.toIso8601String()
                                      : null,
                                };

                                Get.back(result: result);
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () {
                              c.clearSelected();
                            },
                            child: const Text('Batal Pilihan'),
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
