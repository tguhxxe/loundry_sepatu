import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './home_controller.dart';
import '../../shared/widgets/service_section.dart';
import '../../shared/widgets/promo_section.dart';
import '../../shared/widgets/order_section.dart';
import '../../core/theme.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Obx(() => AnimatedBuilder(
              animation: controller.fadeAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: controller.fadeAnimation.value,
                  child: Transform.scale(
                    scale: controller.scaleAnimation.value,
                    child: child,
                  ),
                );
              },
              child: const Text(
                'Shining Clean',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            )),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () => Get.toNamed('/map'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildWelcomeSection(),
              const SizedBox(height: 20),
              _buildQuickStats(),
              const SizedBox(height: 20),
              const ServiceSection(),
              const SizedBox(height: 20),
              const PromoSection(),
              const SizedBox(height: 20),
              const OrderSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildWelcomeSection() {
    return Obx(() => AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutBack,
          height: controller.isWelcomeExpanded.value ? 100 : 100,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: controller.isWelcomeExpanded.value ? 1.0 : 1.0,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFFEBEE),
                    Color(0xFFFFCDD2),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Halo, Selamat Datang!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD32F2F),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Siap membuat sepatu Anda bersih berkilau?',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFD32F2F),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.emoji_emotions,
                        color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildQuickStats() {
    return const Row(
      children: [
        Expanded(
            child: _StatCard(
                value: '50+',
                label: 'Sepatu Terlayani',
                icon: Icons.cleaning_services)),
        SizedBox(width: 12),
        Expanded(
            child: _StatCard(value: '4.9', label: 'Rating', icon: Icons.star)),
        SizedBox(width: 12),
        Expanded(
            child: _StatCard(
                value: '2 Jam', label: 'Waktu Tercepat', icon: Icons.timer)),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return Obx(() => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: (index) {
                if (index == 3) {
                  // Settings button
                  Get.toNamed('/settings');
                } else {
                  controller.changeTabIndex(index);
                }
              },
              selectedItemColor: AppTheme.primaryColor,
              unselectedItemColor: Colors.grey[600],
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Beranda',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.cleaning_services),
                  label: 'Layanan',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'Profil',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ));
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: AppTheme.surfaceColor,
              child: Icon(icon, size: 20, color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
