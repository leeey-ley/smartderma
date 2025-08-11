import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'smart_derma_register_page.dart'; // Import the Register page
import 'login_screen.dart';

// This is the StartupPage widget, serving as the initial screen for the app.
class StartupPage extends StatelessWidget {
  const StartupPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Base dimensions for scaling. Using the dimensions from your previous snippets (assuming a consistent design base).
    const baseWidth = 1080.0; // Using a larger base width for consistency with dashboard/forgot password
    const baseHeight = 2400.0; // Using a larger base height

    // Calculate scaling factors based on current screen size relative to base dimensions.
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / baseHeight;

    // Helper functions for scaling dimensions and font sizes.
    // Scaling font size based on the minimum factor helps maintain readability on different aspect ratios.
    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      // Scaffold provides basic app structure.
      body: SingleChildScrollView( // Allows the content to be scrollable if it exceeds screen height.
        child: Container(
          // Set container dimensions to match the screen for full background coverage.
          width: screenWidth,
          height: screenHeight,
          decoration: const BoxDecoration(
            color: Color(0xFFFFB4A2), // Background color from your design.
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'), // Replace with your background image asset path. Make sure this asset is included in your pubspec.yaml.
              fit: BoxFit.cover, // Cover the entire container with the image.
            ),
          ),
          child: Padding(
            // Apply horizontal padding that scales with the screen width.
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(40)), // Adjusted padding for a simpler layout
            child: Column(
              // Arrange children vertically.
              mainAxisAlignment: MainAxisAlignment.center, // Center content vertically within the column.
              crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch children horizontally to fill the available width.
              children: [
                SizedBox(height: scaleHeight(100)), // Spacing from the top

                // Logo Area (similar to login page)
                Center( // Center the logo horizontally.
                  child: Container(
                    width: scaleWidth(325), // Scaled width for the circular logo container.
                    height: scaleHeight(325), // Scaled height for the circular logo container.
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle, // Make the container circular.
                      color: Color(0xFFFCC0AD), // Circle background color.
                    ),
                    child: Center(
                      child: // Replace with your actual logo image asset
                          Image.asset(
                        'assets/images/SmartDermaLogo.png', // Replace with your logo image asset path
                        width: scaleWidth(350), // Scaled image width
                        height: scaleHeight(350), // Scaled image height
                        // You might need to adjust fit based on your logo's aspect ratio
                        fit: BoxFit.contain,
                      ),
                       // Or use an Icon as a placeholder:
                       // Icon(
                       //   Icons.person_outline, // Placeholder icon
                       //   size: scaleWidth(150), // Scaled icon size
                       //   color: Colors.white, // Icon color
                       // ),
                    ),
                  ),
                ),

                SizedBox(height: scaleHeight(40)), // Spacing below the logo

                // Welcome Text
                Text(
                  'Welcome to Smart Derma',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF79473B), // Text color
                    fontSize: scaleFontSize(40), // Scaled font size
                    fontFamily: 'Roboto', // Font family
                    fontWeight: FontWeight.w800, // Font weight
                    height: 1.2, // Line height
                  ),
                ),

                SizedBox(height: scaleHeight(80)), // Spacing before buttons

                // Register Button
                ElevatedButton(
                  onPressed: () {
                    // Navigate to the registration page
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SmartDermaRegisterPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2C2C2C), // Button background color
                    padding: EdgeInsets.symmetric(vertical: scaleHeight(15)), // Scaled vertical padding
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(scaleWidth(14.47))), // Scaled border radius
                  ),
                  child: Text(
                    'Register',
                    style: TextStyle(color: Colors.white, fontSize: scaleFontSize(30)), // Scaled text style
                  ),
                ),

                SizedBox(height: scaleHeight(20)), // Spacing between buttons

                // Login Button
                ElevatedButton(
                  onPressed: () {
                    // Navigate to the login page
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, // Button background color (white)
                    padding: EdgeInsets.symmetric(vertical: scaleHeight(15)), // Scaled vertical padding
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(scaleWidth(14.47)), // Scaled border radius
                       side: const BorderSide(color: Color(0xFF2C2C2C)), // Add a border for visibility
                     ),
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(color: const Color(0xFF2C2C2C), fontSize: scaleFontSize(30)), // Scaled text style (dark text)
                  ),
                ),

                SizedBox(height: scaleHeight(80)), // Spacing from the bottom
              ],
            ),
          ),
        ),
      ),
    );
  }
}
