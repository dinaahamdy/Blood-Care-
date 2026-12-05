import 'package:flutter/material.dart';
// Widget for Blood Group Box
class BloodGroupCard extends StatelessWidget {
  final String blood;
  const BloodGroupCard({super.key, required this.blood});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade300, width: 1.2),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.water_drop, color: Colors.red.shade300, size: 60),
          Text(
            blood,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
