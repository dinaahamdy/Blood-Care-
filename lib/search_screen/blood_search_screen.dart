import 'package:flutter/material.dart';
import '../blood_request/blood_request_model.dart';
import '../search_widget/blood_widgets.dart';
class BloodSearchScreen extends StatelessWidget {
  final String group;
  const BloodSearchScreen({super.key, this.group = 'B+'});

  @override
  Widget build(BuildContext context) {
    final names =
    ['Cameron Williamson', 'Jenny Wilson', 'Robert Fox', 'Ronald Richards', 'Dianne Russell', 'Courtney Henry', 'Arlene McCoy'];
    return Scaffold(
      appBar:
      AppBar(
          title: Text('Blood Search for “$group”', style: const TextStyle(fontSize: 13)),
          leading: const BackButton(),
          centerTitle: true, toolbarHeight: 55),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        const Padding(padding: EdgeInsets.only(bottom: 10), child: Row(children: [
          Text('Select place  ', style: TextStyle(fontSize: 11)),
          Icon(Icons.location_on_outlined, color: bloodRed, size: 15),
          Text('Dhaka', style: TextStyle(color: bloodRed, fontSize: 11)),
        ])),
        ...names.map((name) => RequestCard(title: name, phone: true)),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('You are viewing donor results'))),
        backgroundColor: Colors.white, foregroundColor: bloodRed, elevation: 2,
        label: const Text('Donor'), icon: const Icon(Icons.keyboard_arrow_up),
      ),
    );
  }
}
