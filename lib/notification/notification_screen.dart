import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // البيانات الوهمية للإشعارات
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Blood Camp',
        'subtitle': 'Dhaka Center create donation nere you!',
        'time': DateTime.now().subtract(const Duration(hours: 1)),
        'icon': Icons.person,
        'color': Colors.green,
        'isToday': true,
      },
      {
        'title': 'Blood Request',
        'subtitle': 'Mohmd Search O- Blood',
        'time': DateTime.now().subtract(const Duration(hours: 2)),
        'icon': Icons.water_drop,
        'color': const Color(0xFFE53935),
        'isToday': true,
      },
      {
        'title': 'Facebook live',
        'subtitle': 'Dhaka blood will live today @ 9 PM',
        'time': DateTime.now().subtract(const Duration(days: 1)),
        'icon': Icons.facebook,
        'color': Colors.blue,
        'isToday': false,
      },
      {
        'title': 'Message request',
        'subtitle': 'Message receive from Dinen. For reply click here',
        'time': DateTime.now().subtract(const Duration(days: 1)),
        'icon': Icons.email,
        'color': const Color(0xFFE53935),
        'isToday': false,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notification',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : _buildNotificationList(notifications),
    );
  }

  // الشكل الفاضي
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined, size: 100, color: Colors.grey.shade300),
          const SizedBox(height: 20),
          const Text(
            'No Notification Yet',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  // الشكل اللي فيه إشعارات
  Widget _buildNotificationList(List<Map<String, dynamic>> notifications) {
    // بنفصل إشعارات النهاردة عن بتاعة إمبارح
    final todayNotifs = notifications.where((n) => n['isToday']).toList();
    final yesterdayNotifs = notifications.where((n) => !n['isToday']).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (todayNotifs.isNotEmpty) ...[
            const Text('Today', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 10),
            ...todayNotifs.map((n) => _buildNotificationItem(n)),
            const SizedBox(height: 20),
          ],
          if (yesterdayNotifs.isNotEmpty) ...[
            const Text('Yesterday', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 10),
            ...yesterdayNotifs.map((n) => _buildNotificationItem(n)),
          ],
        ],
      ),
    );
  }

  // تصميم الإشعار الواحد
  Widget _buildNotificationItem(Map<String, dynamic> notification) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: notification['color'],
            radius: 22,
            child: Icon(notification['icon'], color: Colors.white, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  notification['subtitle'],
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  DateFormat('hh:mm a').format(notification['time']),
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}