import 'package:flutter/material.dart';

class BloodSearchResultScreen extends StatelessWidget {
  const BloodSearchResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          onPressed: () {
            Navigator.pop(context); // للرجوع للشاشة السابقة
          },
        ),
        centerTitle: true,
        title: const Text(
          'Blood Search for "B+"',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Select place row
            Row(
              children: const [
                Text(
                  'Select place',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.location_on, color: Colors.red, size: 16),
                SizedBox(width: 4),
                Text(
                  'Dhaka',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // List of Donors
            Expanded(
              child: ListView(
                children: const [
                  DonorListItem(
                    name: 'Cameron Williamson',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Jenny Wilson',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Robert Fox',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Ronald Richards',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Dianne Russell',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Courtney Henry',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: false,
                  ),
                  DonorListItem(
                    name: 'Arlene McCoy',
                    phone: '+88 01818 121212',
                    isDonorBadgeVisible: true, // دي اللي فيها زرار Donor البرتقالي زي التصميم
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget لتمثيل عنصر المتبرع في القائمة
class DonorListItem extends StatelessWidget {
  final String name;
  final String phone;
  final bool isDonorBadgeVisible;

  const DonorListItem({
    super.key,
    required this.name,
    required this.phone,
    required this.isDonorBadgeVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          // أيقونة نقطة الدم الحمراء
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.water_drop, color: Colors.red, size: 22),
          ),
          const SizedBox(width: 12),
          // اسم المتبرع ورقم الهاتف
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.phone_outlined, size: 13, color: Colors.red),
                    const SizedBox(width: 4),
                    Text(
                      phone,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // زرار Donor البرتقالي الاختياري (اللي ظاهر في التصميم عند أحد العناصر)
          if (isDonorBadgeVisible)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Row(
                children: const [
                  Text(
                    'Donor',
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.keyboard_arrow_up, color: Colors.orange, size: 14),
                ],
              ),
            ),
        ],
      ),
    );
  }
}