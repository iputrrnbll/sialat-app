import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simaru/controllers/dashboard_controller.dart';

import 'tabs/home_tab.dart';
import 'tabs/activity_tab.dart';
import 'tabs/profile_tab.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());

    controller.dashboard();

    final List<Widget> pages = [
      const HomeTab(),
      const ActivityTab(),
      const ProfileTab(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1E3C72),
        title: Obx(() {
          switch (controller.currentIndex.value) {
            case 0:
              return const Text(
                'Dashboard',
                style: TextStyle(color: Colors.white),
              );
            case 1:
              return const Text(
                'Activity Pengguna',
                style: TextStyle(color: Colors.white),
              );
            case 2:
              return const Text(
                'Profil Pengguna',
                style: TextStyle(color: Colors.white),
              );
            default:
              return const Text(
                'SIMARU',
                style: TextStyle(color: Colors.white),
              );
          }
        }),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Get.offAllNamed('/login');
            },
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(
        () =>
            IndexedStack(index: controller.currentIndex.value, children: pages),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
          selectedItemColor: const Color(0xFF1E3C72),
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_rounded),
              label: 'Activity',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
