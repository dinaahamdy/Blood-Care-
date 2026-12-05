import 'package:flutter/material.dart';

import '../blood_groop/blood_group_model.dart';
import '../blood_request/blood_request_model.dart';
import 'blood_donar_model.dart';
class BloodDonarSecreen extends StatefulWidget {
  const BloodDonarSecreen({super.key});

  @override
  State<BloodDonarSecreen> createState() => _BloodRequestSecreenState();
}

class _BloodRequestSecreenState extends State<BloodDonarSecreen> {
  List<String>
  name=["cameron Williamson" ,
    "Jenny Wilson" ,
    "Robert Fox" ,
    "Ronald Richards"

  ],
      phone =["+8801818121212" ,"+8801818121212","+8801818121212","+8801818121212"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Blood Donar ',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),


      body: ListView.builder(
        itemCount: name.length,
        itemBuilder: (context, index) {
          return BloodDonorCard( name: name[index], phone: phone[index],
          );
        },),


    );
  }
}
