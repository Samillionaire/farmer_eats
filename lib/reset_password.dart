import 'package:flutter/material.dart';

import 'forgot_password.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 30.0, top: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FarmerEats',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(
                height: 80,
              ),
              Text(
                'Reset Password',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Text(
                    'Remember your password',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    '  Login',
                    style: TextStyle(
                      color: Color(0xffD5715B),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 60,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  //controller: passwordController,
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "New Password",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: Icon(Icons.lock_outline),
                    prefixIconColor: Colors.black,
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  //controller: passwordController,
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "Confirm New Password",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: Icon(Icons.lock_outline),
                    prefixIconColor: Colors.black,
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Container(
                width: 325,
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xffD5715B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (_) => ForgotPassword()));
                    },
                    child: Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
