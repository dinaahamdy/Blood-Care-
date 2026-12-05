import 'package:flutter/material.dart';


// Widget for Recent Blood Request Card
class BloodRequestCard extends StatelessWidget {
  final String title;
  final String hospital;
  final String date;

  const BloodRequestCard({
    super.key,
    required this.title,
    required this.hospital,
    required this.date,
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
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.water_drop, color: Colors.red, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.local_hospital_outlined, size: 13, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(hospital, style: const TextStyle(color: Colors.grey, fontSize: 11)),


                      ],
                    ),

                    const SizedBox(width: 12),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 13, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(date, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                      ],
                    )

                  ],
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}