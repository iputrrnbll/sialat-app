import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard_controller.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Obx(
                    () => Text(
                      controller.username.value.isNotEmpty
                          ? controller.username.value[0].toUpperCase()
                          : 'D',
                      style: const TextStyle(
                        color: Color(0xFF1E3C72),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Hai, ',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          Obx(
                            () => Text(
                              controller.username.value,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const Text(' 👋'),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Obx(
                        () => Text(
                          controller.email.value,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white60,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Ringkasan Statistik',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),

          Obx(
            () => _buildStatTile(
              icon: Icons.people_alt_rounded,
              title: 'Total User',
              value: '${controller.totalUser.value}',
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 12),

          Obx(
            () => _buildStatTile(
              icon: Icons.meeting_room_rounded,
              title: 'Total Ruangan',
              value: '${controller.totalRuangan.value}',
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 12),

          Obx(
            () => _buildStatTile(
              icon: Icons.bookmark_added_rounded,
              title: 'Total Booking',
              value: '${controller.totalBooking.value}',
              color: Colors.purple,
            ),
          ),
          const SizedBox(height: 12),

          Obx(
            () => _buildStatTile(
              icon: Icons.check_circle_rounded,
              title: 'Ruangan Tersedia',
              value: '${controller.tersedia.value}',
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatTile({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
