import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController with GetTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> scaleAnimation;
  late Animation<Color?> colorAnimation;

  final currentIndex = 0.obs;
  final isWelcomeExpanded = true.obs;

  @override
  void onInit() {
    super.onInit();
    initializeAnimations();
    isWelcomeExpanded.value = true;
  }

  void initializeAnimations() {
    animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOutCubic,
    ));

    scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.elasticOut),
    );

    colorAnimation = ColorTween(
      begin: const Color(0xFFB71C1C),
      end: const Color(0xFFD32F2F),
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    ));

    animationController.forward();
  }

  void changeTabIndex(int index) {
    currentIndex.value = index;

    if (index == 1) {
      // Navigate to Services
      Get.toNamed('/services');
      // Reset tab index after navigation
      Future.delayed(const Duration(milliseconds: 300), () {
        currentIndex.value = 0;
      });
    } else if (index == 2) {
      // Navigate to Profile
      Get.toNamed('/profile');
      // Reset tab index after navigation
      Future.delayed(const Duration(milliseconds: 300), () {
        currentIndex.value = 0;
      });
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}