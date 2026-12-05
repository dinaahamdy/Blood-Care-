import 'package:flutter/material.dart';
import '../create_request_screen/create_request_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../profile_details_screen/profile_details_screen.dart';

class SignupScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create an account',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Fill in the form below to get started',
                  style: TextStyle(fontSize: 13, color: Colors.grey)),
              SizedBox(height: 30),
              Text('Name', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Type name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text('Mobile', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Type your number',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text('Password', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(),
                ),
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
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => ProfileDetailsScreen()),
                    );
                  },
                  child: Text('Sign Up',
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
