import 'dart:convert';
import 'package:farmer_eats/auth_service.dart';
import 'package:farmer_eats/login.dart';
import 'package:farmer_eats/signup/sign_up2.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Signup1 extends StatefulWidget {
  const Signup1({super.key});

  @override
  State<Signup1> createState() => _Signup1State();
}

class _Signup1State extends State<Signup1> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isNotValidate = false;

  @override
  void dispose() {
    emailController.dispose();
    phoneNumberController.dispose();
    fullNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 30.0, top: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('FarmerEats', style: TextStyle(fontSize: 16)),
              SizedBox(height: 25),
              Text('Signup 1 of 4', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 8),
              Text(
                'Welcome!',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              // Your other form fields here...
              Row(
                children: [
                  GestureDetector(
                    onTap: ()=>AuthService().signInWithGoogle(),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      height: 50,
                      width: 90,
                      child: Image.asset('assets/images/icons8-google 1.png'),
                    ),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 50,
                    width: 90,
                    child: Image.asset('assets/images/icons8-apple-logo 1.png'),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 50,
                    width: 90,
                    child: Image.asset('assets/images/facebooklogo.png'),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 138.0),
                child: Text(
                  'or signup with',
                  style: TextStyle(color: Colors.grey, fontSize: 10),
                ),
              ),
              SizedBox(
                height: 20,
              ),

              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  controller: fullNameController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    hintText: "Full Name",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/Group 54@2x.png', width: 20),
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
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(

                  controller: emailController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    hintText: "Email Address",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/Vector@2x.png', width: 20),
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
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: phoneNumberController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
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
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  controller: passwordController,
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  obscureText: true,
                  decoration: InputDecoration(
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Password',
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
                  controller: passwordController,
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  obscureText: true,
                  decoration: InputDecoration(
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Re-Enter Password',
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: Icon(Icons.lock_outline),
                    prefixIconColor: Colors.black,
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Login()));
                        },
                        child: Text('Login',
                            style: TextStyle(
                                decoration: TextDecoration.underline))),
                    GestureDetector(
                      onTap: () {
                        if (emailController.text.isNotEmpty &&
                            fullNameController.text.isNotEmpty &&
                            phoneNumberController.text.isNotEmpty &&
                            passwordController.text.isNotEmpty) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SignUp2(
                                fullName: fullNameController.text,
                                email: emailController.text,
                                phone: phoneNumberController.text,
                                password: passwordController.text,
                              ),
                            ),
                          );
                        } else {
                          setState(() {
                            _isNotValidate = true;
                          });
                        }
                      },
                      child: Container(
                        width: 225,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Color(0xffD5715B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'Continue',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
