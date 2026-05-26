import 'package:farmer_eats/signup/signup_3.dart';
import 'package:farmer_eats/signup/signup_confirmation.dart';
import 'package:flutter/material.dart';

import '../forgot_password.dart';

class Signup4 extends StatefulWidget {
  const Signup4({super.key});

  @override
  State<Signup4> createState() => _Signup4State();
}

class _Signup4State extends State<Signup4> {
  final List<String> days = ['M', 'T', 'W', 'Th', 'F', 'S', 'Su'];
  final List<String> timeSlots = [
    '8:00am - 10:00am',
    '10:00am - 1:00pm',
    '1:00pm - 4:00pm',
    '4:00pm - 7:00pm',
    '7:00pm - 9:00pm',
  ];

  // To store the currently selected day
  String? selectedDay;

  // To store selected time slots for each day
  Map<String, Set<int>> selectedTimeSlots = {};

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
                height: 25,
              ),
              Text(
                'Signup 4 of 4',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                'Business Hours',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: Text(
                  'Choose the hours your farm is open for pickups. This will allow customers to order deliveries.',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              SizedBox(
                height: 40,
              ),

              // Days Row
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: days.map((day) {
                    bool isSelected = selectedDay == day;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          // Select the day
                          selectedDay = day;
                        });
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Color(0xffD5715B)
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            day,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              SizedBox(height: 20),

              // Time Slots Grid
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: timeSlots.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    // Ensure the selected day's time slot set is initialized
                    selectedTimeSlots.putIfAbsent(selectedDay ?? '', () => {});

                    // Check if the current time slot is selected for the selected day
                    bool isSelected = selectedDay != null &&
                        selectedTimeSlots[selectedDay]!.contains(index);

                    return GestureDetector(
                      onTap: selectedDay != null
                          ? () {
                        setState(() {
                          // Toggle time slot selection for the selected day
                          if (isSelected) {
                            selectedTimeSlots[selectedDay]!.remove(index);
                          } else {
                            selectedTimeSlots[selectedDay]!.add(index);
                          }
                        });
                      }
                          : null, // Only allow tapping when a day is selected
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Color(0xffF8C569)
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            timeSlots[index],
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Signup and Back Button Row
              SizedBox(height: 180),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Signup3()));  // This will navigate back to the previous screen
                      },
                      child: Image.asset(
                        'assets/images/arrow_back.png',
                        height: 18,
                      ),
                    ),
                    Container(
                      width: 225,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Color(0xffD5715B),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (_) => SignupConfirmation()));
                          },
                          child: Text(
                            'Signup',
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
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
