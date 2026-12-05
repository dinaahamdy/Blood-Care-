// import 'package:flutter/material.dart';
//
// class SearchResultsScreen extends StatelessWidget {
//   const SearchResultsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         title: const Text(
//           'Search',
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Search Bar
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               decoration: BoxDecoration(
//                 color: Colors.grey[50],
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey.shade200),
//               ),
//               child: const TextField(
//                 decoration: InputDecoration(
//                   icon: Icon(Icons.search, color: Colors.grey),
//                   hintText: 'B+ Blood',
//                   border: InputBorder.none,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Search Result for "B+ Blood"',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 12),
//
//             // List of Request Cards
//             Expanded(
//               child: ListView(
//                 children: const [
//                   BloodRequestCard(
//                     title: 'Emergency B+ Blood Needed',
//                     subtitle: 'Hospital Name',
//                     date: '12 Feb 2022',
//                     isPhone: false,
//                   ),
//                   BloodRequestCard(
//                     title: 'Emergency B+ Blood Needed',
//                     subtitle: 'Hospital Name',
//                     date: '12 Feb 2022',
//                     isPhone: false,
//                   ),
//                   BloodRequestCard(
//                     title: 'Emergency B+ Blood Needed',
//                     subtitle: 'Hospital Name',
//                     date: '12 Feb 2022',
//                     isPhone: false,
//                   ),
//                   BloodRequestCard(
//                     title: 'Cameron Williamson',
//                     subtitle: '+88 01818 121212',
//                     date: '',
//                     isPhone: true,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 1,
//         selectedItemColor: Colors.red,
//         unselectedItemColor: Colors.grey,
//         showUnselectedLabels: true,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: 'Search',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.grid_view_outlined),
//             label: 'More',
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // Widget كارت طلب الدم أو المتبرع
// class BloodRequestCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String date;
//   final bool isPhone;
//
//   const BloodRequestCard({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.date,
//     required this.isPhone,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.red.shade50,
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.water_drop, color: Colors.red, size: 22),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 13,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     Icon(
//                       isPhone ? Icons.phone_outlined : Icons.local_hospital_outlined,
//                       size: 13,
//                       color: Colors.grey,
//                     ),
//                     const SizedBox(width: 4),
//                     Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
//                     if (date.isNotEmpty) ...[
//                       const SizedBox(width: 12),
//                       const Icon(Icons.calendar_today_outlined, size: 13, color: Colors.grey),
//                       const SizedBox(width: 4),
//                       Text(date, style: const TextStyle(color: Colors.grey, fontSize: 11)),
//                     ],
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }