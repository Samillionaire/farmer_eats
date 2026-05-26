import 'package:farmer_eats/login.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding3 extends StatelessWidget {
  final PageController controller;
   Onboarding3({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Color(0xffF8C569),
          child: Column(
            children: [
              SafeArea(
                child: Image.asset('assets/images/onboarding3.png'),
              ),
              SizedBox(height: 20),
              Container(
                height: 420,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(40),
                    right: Radius.circular(40),
                  ),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 25),
                    Center(
                      child: Text(
                        'Local',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      '   Join a growing community of responsible',
                      style: TextStyle(color: Color(0xff261C12)),
                    ),
                    Text(
                      '  consumers and producers making a difference.',
                      style: TextStyle(color: Color(0xff261C12)),
                    ),
                    SizedBox(height: 30),
                    SmoothPageIndicator(
                      effect: ExpandingDotsEffect(
                        activeDotColor: Colors.black87,
                        dotHeight: 7,
                        dotWidth: 6,
                        dotColor: Colors.black87,
                      ),
                      controller: controller,
                      count: 3,
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    Container(
                      width: 200,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Color(0xffF8C569),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Join the movement!',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                            fontSize: 13,
                            decoration: TextDecoration.underline),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
