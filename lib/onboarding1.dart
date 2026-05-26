import 'package:farmer_eats/login.dart';
import 'package:farmer_eats/onboarding2.dart';
import 'package:farmer_eats/onboarding3.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding1 extends StatefulWidget {
  const Onboarding1({super.key});

  @override
  State<Onboarding1> createState() => _Onboarding1State();
}

class _Onboarding1State extends State<Onboarding1> {
  PageController _pageController = PageController();
  Color _containerColor = Color(0xff5EA25F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                if (page == 1) {
                  _containerColor = Color(0xffD5715B);
                } else if (page == 2) {
                  _containerColor = Color(0xffF8C569);
                } else {
                  _containerColor = Color(0xff5EA25F);
                }
              });
            },
            children: [
              // Onboarding1
              SingleChildScrollView(
                child: Container(
                  color: Color(0xff5EA25F),
                  child: Column(
                    children: [
                      SafeArea(
                        child: Image.asset('assets/images/onboard1_1.png'),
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
                                'Quality',
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                            SizedBox(height: 40),
                            Text(
                              '   Sell your farm fresh products directly to',
                              style: TextStyle(color: Color(0xff261C12)),
                            ),
                            Text(
                              '  consumers, cutting out the middleman and',
                              style: TextStyle(color: Color(0xff261C12)),
                            ),
                            Text(
                              'reducing emissions of the global supply chain.',
                              style: TextStyle(color: Color(0xff261C12)),
                            ),
                            SizedBox(height: 40),
                            SmoothPageIndicator(
                              effect: ExpandingDotsEffect(
                                activeDotColor: Colors.black87,
                                dotHeight: 7,
                                dotWidth: 6,
                                dotColor: Colors.black, // Change for visibility
                              ),
                              controller: _pageController,
                              count: 3, // Set dot count to 3
                            ),
                            SizedBox(
                              height: 50,
                            ),
                            Container(
                              width: 200,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Color(0xff5EA25F),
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
              // Onboarding2
              Onboarding2(
                controller: _pageController,
              ),
              // Onboarding3
              Onboarding3(
                controller: _pageController,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
