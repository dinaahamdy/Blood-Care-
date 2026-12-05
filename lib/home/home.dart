import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../blood_donar/bloodDonarScreen.dart';
import '../blood_groop/blood_group_model.dart';
import '../blood_request/blood_request_model.dart';
import '../create_donate_screen/create_donate_screen.dart';
import '../create_request_screen/create_request_screen.dart';
import '../inbox/inbox_screen.dart';
import '../notification/notification_screen.dart';
import '../search_screen/search_home_screen.dart';
import 'active_as.dart';
class home extends StatefulWidget {
  const home ({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List <String> type=[
    "Blood Donar",
    "Blood Recepent",
    "Create Post ",
    "Blood Given"

  ] , about=[
    "120 post ",
    "120 post",
    "it's Easy! 3 step",
    "it's Easy! 1 step "
  ];

  List<FaIcon> iccon =[
    FaIcon(FontAwesomeIcons.droplet, color: Colors.red),
    FaIcon(FontAwesomeIcons.kitMedical, color: Colors.red),
    FaIcon(FontAwesomeIcons.droplet, color: Colors.red),
    FaIcon(FontAwesomeIcons.briefcaseMedical, color: Colors.red)

  ];


  @override
  Widget build(BuildContext context) {

    List<VoidCallback> onTap=[
      () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BloodDonarSecreen(),
        ),
      );
    },
          () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>  CreateRequestScreen(),
          ),
        );
      },
      (){}
      ,
          () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CreateDonateScreen(),
          ),
        );
      },


    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          // أيقونة الإشعارات
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ),
              );
            },
          ),
          // أيقونة الرسائل
          IconButton(
            icon: const Icon(Icons.mail_outline, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InboxScreen()),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: TextField(
                // onTap:() {
                //   // الانتقال إلى شاشة البحث باستخدام Navigator
                //   Navigator.push(
                //     context,
                //     MaterialPageRoute(builder: (context) => SearchHomeScreen()),
                //   );
                // },
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Search Blood',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),
            Image.asset("assets/images/home.png", width: double.infinity,),

            // Active as  Group Section Title
            const Text(
              'Active AS',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              itemCount: type.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                // crossAxisSpacing: 10,
                // mainAxisSpacing: 12,
                childAspectRatio: 2,
              ),
              itemBuilder: (context, index) {
                return ActiveAs(
                  onTap: onTap[index],
                  type: type[index],
                  about: about[index],
                  iccon: iccon[index],
                );
              },
            ),

            // Blood Group Section Title
            const Text(
              'Blood Group',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            // Blood Groups Grid
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: const [
                BloodGroupCard(blood: 'A+'),
                BloodGroupCard(blood: 'A-'),
                BloodGroupCard(blood: 'B+'),
                BloodGroupCard(blood: 'B-'),
                BloodGroupCard(blood: 'AB+'),
                BloodGroupCard(blood: 'AB-'),
                BloodGroupCard(blood: 'O+'),
                BloodGroupCard(blood: 'O-'),
              ],
            ),
            const SizedBox(height: 24),

            // Recent viewed
            const Text(
              'Recently Viewed',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            // Request Cards
            const BloodRequestCard(
              title: 'Emergency B+ Blood Need for oldman',
              hospital: 'Hospital Name',
              date: '12 Feb 2022',
            ),
            const BloodRequestCard(
              title: 'Blood Needed for oldman (B+)',
              hospital: 'Hospital Name',
              date: '12 Feb 2022',
            ),
            const SizedBox(height: 16),

          ],
        ),
      ),


    );
  }
}
