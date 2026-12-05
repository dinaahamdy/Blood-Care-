import 'package:flutter/material.dart';
import '../nav.dart';
import '../profile_details_screen/profile_details_screen.dart';
import '../signup_screen/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text('Welcome to Blood Care!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Enter your email and password to login',
                  style: TextStyle(fontSize: 13, color: Colors.grey)),
              SizedBox(height: 30),
              Text('Mobile', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Type Mobile',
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
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                  );},
                  child: Text('Login',
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
              Spacer(),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SignupScreen()),
                        );
                      },
                      child: Text('Sign up',
                          style: TextStyle(
                              color: Color(0xFFE53935),
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
