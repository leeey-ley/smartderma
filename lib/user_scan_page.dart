import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:math' as math;

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  double screenWidth = 0;
  double screenHeight = 0;
  late double widthScaleFactor;
  late double heightScaleFactor;
  late double Function(double) scaleWidth;
  late double Function(double) scaleHeight;
  late double Function(double) scaleFontSize;

  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _selectedImage = File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calculate responsive scale factors
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    widthScaleFactor = screenWidth / 1080.0;
    heightScaleFactor = screenHeight / 2400.0;
    scaleWidth = (double value) => value * widthScaleFactor;
    scaleHeight = (double value) => value * heightScaleFactor;
    scaleFontSize =
        (double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      backgroundColor: const Color(0xFFFFB4A2),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: screenWidth,
              height: scaleHeight(300),
              color: const Color(0xFFB5828C),
              alignment: Alignment.center,
              child: Text(
                'SCAN',
                style: TextStyle(
                  fontSize: scaleFontSize(50),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Image Preview Box
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: screenWidth * 0.8,
                height: screenWidth * 0.8, // make it square
                margin: EdgeInsets.symmetric(vertical: scaleHeight(20)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(scaleWidth(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: scaleWidth(10),
                      offset: Offset(0, scaleHeight(5)),
                    )
                  ],
                  image: _selectedImage != null
                      ? DecorationImage(
                          image: FileImage(_selectedImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _selectedImage == null
                    ? Icon(
                        Icons.camera_alt,
                        size: scaleFontSize(100),
                        color: const Color(0xFFB5828C),
                      )
                    : null,
              ),
            ),
            // Upload / Scan Button
            ElevatedButton(
              onPressed: _selectedImage != null ? () {} : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB5828C),
                padding: EdgeInsets.symmetric(
                  horizontal: scaleWidth(50),
                  vertical: scaleHeight(20),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(scaleWidth(30)),
                ),
              ),
              child: Text(
                'Upload / Scan',
                style: TextStyle(
                  fontSize: scaleFontSize(35),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Instruction Text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: scaleWidth(40)),
              child: Text(
                'Tap the box above to select an image.\nScan functionality will be added soon!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: scaleFontSize(28),
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
