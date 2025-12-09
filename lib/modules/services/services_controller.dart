import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ServicesController extends GetxController {
  final selectedService = 0.obs;
  final isLoading = false.obs;

  final List<Map<String, dynamic>> services = [
    {
      'id': 1,
      'title': 'Cuci Biasa',
      'price': 'Rp 25.000',
      'icon': 'clean_hands',
      'description': 'Pembersihan dasar dan pengeringan standar',
      'color': 0xFFFFCDD2,
      'time': '1-2 Hari',
      'features': ['Pembersihan luar', 'Pengeringan alami', 'Pengharum']
    },
    {
      'id': 2,
      'title': 'Cuci Express',
      'price': 'Rp 40.000',
      'icon': 'flash_on',
      'description': 'Selesai dalam 3 jam, hasil maksimal',
      'color': 0xFFF8BBD0,
      'time': '3-6 Jam',
      'features': ['Pembersihan cepat', 'Pengeringan khusus', 'Protection spray']
    },
    {
      'id': 3,
      'title': 'Cuci Premium',
      'price': 'Rp 60.000',
      'icon': 'workspace_premium',
      'description': 'Perawatan lengkap + protection spray',
      'color': 0xFFF48FB1,
      'time': '1 Hari',
      'features': ['Deep cleaning', 'Waterproofing', 'UV protection', 'Aroma therapy']
    },
  ];

  void selectService(int index) {
    selectedService.value = index;
  }

  Future<void> bookService(Map<String, dynamic> service) async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;

    Get.snackbar(
      'Booking Berhasil!',
      'Anda telah memesan ${service['title']}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }
}