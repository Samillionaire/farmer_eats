import 'dart:convert';
import 'package:farmer_eats/signup/signup_3.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../uihelperbutton/textfield_Name.dart';

class SignUp2 extends StatefulWidget {
  final String fullName;
  final String email;
  final String phone;
  final String password;

  const SignUp2({
    super.key,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
  });

  @override
  State<SignUp2> createState() => _SignUp2State();
}

class _SignUp2State extends State<SignUp2> {
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController informalNameController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  Future<void> registerUser() async {
    var regBody = {
      "full_name": widget.fullName,
      "email": widget.email,
      "phone": widget.phone,
      "password": widget.password,
      "business_name": businessNameController.text,
      "informal_name": informalNameController.text,
      "address": streetAddressController.text,
      "city": cityController.text,
      "state": stateController.text,
      "zip_code": zipCodeController.text
    };

    var response = await http.post(
      Uri.parse('https://sowlab.com/assignment/'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    if (response.statusCode == 200) {
      // Success - handle accordingly
      print("Registration successful");
    } else {
      // Failure - handle accordingly
      print("Registration failed");
    }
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
              Text('Signup 2 of 4', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 8),
              Text(
                'Farm Info!',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(right: 30.0),
              child: TextField(
                controller: businessNameController,
                style: TextStyle(color: Colors.black),
                textInputAction: TextInputAction.next,
                autofocus: false,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey,width: 0.0)

                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: 'Business Name',
                  hintStyle: TextStyle(color: Colors.black12),
                  prefixIcon: SizedBox(
                    width: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/business_name_logo.png', width: 20),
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
                  controller: informalNameController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    hintText: 'Informal Name',
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/simely_logo.png', width: 20),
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
                  controller: streetAddressController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    hintText: 'Street Address',
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/address_logo.png', width: 20),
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
                  controller: cityController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey,width: 0.0)

                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    hintText: 'City',
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/location_logo.png', width: 20),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 50,
                    width: 125,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: TextField(
                              controller: stateController,
                              style: TextStyle(color: Colors.black),
                              textInputAction: TextInputAction.next,
                              autofocus: false,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'State',
                                hintStyle: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                          Image.asset(
                            'assets/images/Polygon 1@2x.png',
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 28.0),
                    child: Container(
                      height: 50,
                      width: 190,
                      child: TextField(
                        controller: zipCodeController,
                        style: TextStyle(color: Colors.black),
                        textInputAction: TextInputAction.next,
                        autofocus: false,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey, width: 0.0),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          hintText: 'Enter Zipcode',
                          hintStyle: TextStyle(color: Colors.black12),
                          fillColor: Colors.grey.shade200,
                          filled: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 160),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        'assets/images/arrow_back.png',
                        height: 18,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        registerUser();
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>  Signup3()));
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
                    ),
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
