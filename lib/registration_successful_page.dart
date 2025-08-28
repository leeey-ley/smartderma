import 'package:flutter/material.dart';
import 'sign_in_page.dart'; // Import the login screen
import 'dart:math' as math;

class RegistrationSuccessfulPage extends StatelessWidget {
  const RegistrationSuccessfulPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    const baseWidth = 411.4;
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / 896.0;

    double scaleWidth(double value) => value * widthScaleFactor;
    // ignore: unused_element
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(color: Color(0xFFFFB4A2)),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: screenHeight * 0.15,
              child: Container(
                width: scaleWidth(200),
                height: scaleWidth(200),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFCC0AD),
                ),
                child: Center(
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: scaleWidth(100),
                  ),
                ),
              ),
            ),
            Positioned(
              top: screenHeight * 0.45,
              child: Text(
                'REGISTRATION',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: scaleFontSize(36),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
            Positioned(
              top: screenHeight * 0.5,
              child: Text(
                'SUCCESSFUL!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: scaleFontSize(36),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
            Positioned(
              bottom: screenHeight * 0.1,
              child: InkWell(
                onTap: () {
                  // Navigate to the login page using push
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignInPage()),
                  );
                },
                child: Container(
                  width: scaleWidth(200),
                  padding: EdgeInsets.all(scaleWidth(12)),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2C2C2C),
                    borderRadius: BorderRadius.circular(scaleWidth(16)),
                  ),
                  child: Center(
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: const Color(0xFFF5F5F5),
                        fontSize: scaleFontSize(16),
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}