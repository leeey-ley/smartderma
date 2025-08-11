import 'package:flutter/material.dart';
import 'dart:math' as math;

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Base dimensions for scaling
    const baseWidth = 1080.0;
    const baseHeight = 2400.0;

    // Calculate scaling factors
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / baseHeight;

    // Helper functions for scaling
    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"), // Background image
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            // Logo in the center of the page
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Enlarged Logo
                  Image.asset(
                    'assets/images/SmartDermaLogo.png', // Replace with your logo path
                    width: scaleWidth(300) * 2, // Enlarged by 200%
                    height: scaleHeight(300) * 2, // Enlarged by 200%
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 20), // Spacing below the logo
                  // Enlarged Dialog Box Text
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: scaleWidth(100), // Enlarged by 500%
                      vertical: scaleHeight(50), // Enlarged by 500%
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8), // Semi-transparent background
                      borderRadius: BorderRadius.circular(20), // Adjusted for larger size
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10, // Increased shadow blur for larger box
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Text(
                      'Press the Scan button to see options for scanning!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: scaleFontSize(30), // Enlarged font size
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
