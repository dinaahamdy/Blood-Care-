import 'package:flutter/material.dart';

class CreateRequestScreen extends StatefulWidget {
  @override
  State<CreateRequestScreen> createState() => _CreateRequestState();
}

class _CreateRequestState extends State<CreateRequestScreen> {
  String? bloodType;
  String? city;
  String? urgency;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFE53935),
        title: Text('Create Request', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Blood Type', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: bloodType,
                decoration: InputDecoration(
                  hintText: 'Select blood type',
                  border: OutlineInputBorder(),
                ),
                items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => bloodType = v),
              ),
              SizedBox(height: 16),
              Text('City', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: city,
                decoration: InputDecoration(
                  hintText: 'Select city',
                  border: OutlineInputBorder(),
                ),
                items: ['Cairo', 'Giza', 'Alexandria', 'Mansoura']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => city = v),
              ),
              SizedBox(height: 16),
              Text('Hospital', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Hospital name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text('Urgency', style: TextStyle(fontSize: 13)),
              SizedBox(height: 12),
              Row(
                children: ['Normal', 'Urgent', 'Critical'].map((u) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text(u),
                        selected: urgency == u,
                        selectedColor: Color(0xFFE53935),
                        labelStyle: TextStyle(
                          color: urgency == u ? Colors.white : Colors.black,
                        ),
                        onSelected: (_) => setState(() => urgency = u),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE53935),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Request Submitted!')),
                    );
                  },
                  child: Text('Submit Request',
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
