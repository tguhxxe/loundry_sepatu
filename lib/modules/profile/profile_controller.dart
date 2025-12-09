import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  final isLoading = false.obs;

  // PERBAIKAN: Deklarasi tipe data secara eksplisit
  final RxMap<String, String> userData = <String, String>{
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'phone': '+62 812-3456-7890',
    'memberSince': '2024',
  }.obs;

  // Data terpisah untuk nilai numerik
  final totalOrders = 15.obs;
  final points = 1200.obs;

  final List<Map<String, dynamic>> orderHistory = [
    {
      'id': 'ORD001',
      'service': 'Cuci Premium',
      'date': '2024-01-15',
      'status': 'Selesai',
      'price': 'Rp 60.000',
    },
    {
      'id': 'ORD002',
      'service': 'Cuci Express',
      'date': '2024-01-10',
      'status': 'Selesai',
      'price': 'Rp 40.000',
    },
    {
      'id': 'ORD003',
      'service': 'Cuci Biasa',
      'date': '2024-01-05',
      'status': 'Selesai',
      'price': 'Rp 25.000',
    },
  ];

  Future<void> updateProfile(Map<String, String> newData) async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Update data using RxMap API
    userData.assignAll({
      ...userData,
      ...newData,
    });

    isLoading.value = false;

    Get.snackbar(
      'Berhasil!',
      'Profil berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Get.offAllNamed('/home');
              Get.snackbar(
                'Logout Berhasil',
                'Anda telah logout dari akun',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
