import 'package:farmer_eats/verify_otp.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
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
                'Forgot Password?',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Text(
                    'Remember your password?',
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
                  keyboardType: TextInputType.number,
                  //controller: emailController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "Phone Number",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/Vector.png', width: 20),
                        ],
                      ),
                    ),
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(height: 20),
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
                    onTap: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>VerifyOtp()));
                    },
                    child: Text(
                      'Send Code',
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
