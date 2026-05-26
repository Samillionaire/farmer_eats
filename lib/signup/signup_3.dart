import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart'; // Add this import for file picker

import 'signup_4.dart';

class Signup3 extends StatefulWidget {
  const Signup3({super.key});

  @override
  State<Signup3> createState() => _Signup3State();
}

class _Signup3State extends State<Signup3> {
  String? _fileName; // Variable to store the name of the selected file

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'], // Limiting file selection to PDF only
      //allowMultiple: true,
    );

    if (result != null) {
      PlatformFile file = result.files.first;

      // Update state with the file name
      setState(() {
        _fileName = file.name;
      });
    } else {
      // User canceled the picker
      setState(() {
        _fileName = null;
      });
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
              Text(
                'FarmerEats',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(
                height: 25,
              ),
              Text(
                'Signup 3 of 4',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                'Verification',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: Text(
                  'Attached proof of Department of Agriculture registrations i.e. Florida Fresh, USDA Approved, USDA Organic',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 28.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Attach Proof of Registration'),
                    GestureDetector(
                      onTap: _pickFile, // Trigger file picking when the icon is clicked
                      child: CircleAvatar(
                        backgroundColor: Color(0xffD5715B),
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Display the selected file's name, if any
              if (_fileName != null)
                Padding(
                  padding: const EdgeInsets.only(right: 28.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_fileName!),
                      IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _fileName = null; // Clear the file name when 'X' is pressed
                          });
                        },
                      ),
                    ],
                  ),
                ),

              SizedBox(height: 345),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap : (){
                        Navigator.pop(context);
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
                                context, MaterialPageRoute(builder: (_) => Signup4()));
                          },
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
