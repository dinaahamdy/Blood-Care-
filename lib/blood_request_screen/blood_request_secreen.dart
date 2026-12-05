import 'package:flutter/material.dart';

import '../blood_groop/blood_group_model.dart';
import '../blood_request/blood_request_model.dart';
class BloodRequestSecreen extends StatefulWidget {
  const BloodRequestSecreen({super.key});

  @override
  State<BloodRequestSecreen> createState() => _BloodRequestSecreenState();
}

class _BloodRequestSecreenState extends State<BloodRequestSecreen> {
  List<String>
  title=[ 'Blood Needed for oldman (B+)',
    'Emergency B+ Blood Need for oldman',
    'Blood Needed for oldman (B+)',
    'Emergency B+ Blood Need for oldman',
  ],
      hospital=[ 'Hospital Name', 'Hospital Name','Hospital Name','Hospital Name',] ,
  date =['12 Feb 2026','12 Feb 2026','12 Feb 2026','12 Feb 2026',];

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
          'Blood Request',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),


      body: ListView.builder(
              itemCount: title.length,
              itemBuilder: (context, index) {
              return BloodRequestCard( title: title[index],
                                      hospital: hospital[index],
                                      date: date[index],
              );
              },),


                  );
  }
}
