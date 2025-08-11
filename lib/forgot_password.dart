import 'package:flutter/material.dart';
import 'dart:math' as math;

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Base dimensions for scaling. Using the dimensions from your provided snippet (1080x2400) as the base.
    const baseWidth = 1080.0;
    const baseHeight = 2400.0;

    // Calculate scaling factors
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / baseHeight;

    // Helper functions for scaling dimensions and font sizes
    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    // Scale font size based on the minimum of width and height scale factors for better consistency across orientations
    double scaleFontSize(double value) => value * math.min(widthScaleFactor, heightScaleFactor);


    return Scaffold(
      // Scaffold provides basic app structure, including AppBar and body.
      // An AppBar is added for better navigation context (back button).
      appBar: AppBar(
        title: Text(
          'Forgot Password',
           style: TextStyle(fontSize: scaleFontSize(50)), // Scale AppBar title font size
        ),
        backgroundColor: Colors.transparent, // Make AppBar transparent to show background image
        elevation: 0, // Remove shadow
        leading: IconButton( // Add a leading back button
          icon: const Icon(Icons.arrow_back),
          color: const Color(0xFF2C2C2C), // Icon color
          iconSize: scaleFontSize(24), // Scaled icon size
          onPressed: () {
            Navigator.pop(context); // Navigate back
          },
        ),
      ),
      extendBodyBehindAppBar: true, // Extend body behind the AppBar to show background image

      body: Container(
        // Let the container take the full available screen dimensions
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          // KEEPING THE BACKGROUND IMAGE as requested
          image: DecorationImage(
            // Replace "assets/images/background.png" with the actual path to your background image asset
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover, // Ensures the image covers the entire container
          ),
        ),
        // Using a Stack to position elements freely on top of the background
        child: Stack(
          children: [
            // Background oval shape (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(307), // Scaled X-coordinate from snippet
              top: scaleHeight(471.86), // Scaled Y-coordinate from snippet
              child: Container(
                width: scaleWidth(499.87), // Scaled Width from snippet
                height: scaleHeight(474.61), // Scaled Height from snippet
                decoration: const ShapeDecoration(
                  color: Color(0xFFFCC0AD), // Oval color from the original data
                  shape: OvalBorder(), // Oval shape
                ),
              ),
            ),
            // Logo Container with image (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(318.53), // Scaled X-coordinate from snippet
              top: scaleHeight(453), // Scaled Y-coordinate from snippet
              child: Container(
                width: scaleWidth(512), // Scaled Width from snippet
                height: scaleHeight(512), // Scaled Height from snippet
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    // Using AssetImage for a local logo image asset
                    // Replace "assets/your_logo_image.png" with the actual path to your logo image asset
                    image: AssetImage("assets/images/SmartDermaLogo.png"), // Assuming this is your logo asset
                    fit: BoxFit.cover, // Ensures the image covers the container
                  ),
                ),
              ),
            ),
            // "Smart Derma" text (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(376.17), // Scaled X-coordinate from snippet
              top: scaleHeight(860.36), // Scaled Y-coordinate from snippet
              child: SizedBox(
                width: scaleWidth(384.64), // Scaled Width from snippet
                height: scaleHeight(39.66), // Scaled Height from snippet
                child: Transform.rotate(
                  // Rotation applied to the text (rotation is not typically scaled)
                  angle: -0.02, // Rotation in radians from the original data
                  child: Text(
                    'Smart Derma',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF79473B), // Text color from the original data
                      fontSize: scaleFontSize(35), // Scaled font size from snippet
                      fontFamily: 'Roboto', // Font family from the original data
                      fontWeight: FontWeight.w800, // Font weight from the original data
                      height: 1.40, // Line height from the original data
                    ),
                  ),
                ),
              ),
            ),
            // "Still Having Trouble?" text (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(458), // Scaled X-coordinate from snippet
              top: scaleHeight(1659), // Scaled Y-coordinate from snippet
              child: SizedBox(
                width: scaleWidth(391), // Scaled Width from snippet
                child: Text(
                  'Still Having Trouble?',
                  style: TextStyle(
                    color: const Color(0xFF2C2C2C), // Text color from the original data
                    fontSize: scaleFontSize(38.36), // Scaled font size from snippet
                    fontFamily: 'Inter', // Font family from the original data
                    fontWeight: FontWeight.w700, // Font weight from the original data
                    height: 1, // Line height from the original data
                  ),
                ),
              ),
            ),
            // Email Address Input Field Container (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(223), // Scaled X-coordinate from snippet
              top: scaleHeight(1715), // Scaled Y-coordinate from snippet
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: scaleWidth(498)), // Scaled Min width from snippet
                child: Container(
                  width: scaleWidth(627), // Scaled Width from snippet
                  height: scaleHeight(124), // Scaled Height from snippet
                  padding: EdgeInsets.symmetric(horizontal: scaleWidth(33.20), vertical: scaleHeight(24.90)), // Scaled Padding from snippet
                  decoration: ShapeDecoration(
                    color: Colors.white, // Background color from the original data
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: scaleWidth(2.08), // Scaled Border width from snippet
                        strokeAlign: BorderSide.strokeAlignCenter,
                        color: const Color(0xFFD9D9D9), // Border color from the original data
                      ),
                      borderRadius: BorderRadius.circular(scaleWidth(16.60)), // Scaled Border radius from snippet
                    ),
                    shadows: [ // Box shadows (scaling blurRadius and offset might be needed for perfect match)
                      BoxShadow(
                        color: const Color(0x3F000000),
                        blurRadius: scaleWidth(8.30), // Scaled blur radius from snippet
                        offset: Offset(scaleWidth(0), scaleHeight(8.30)), // Scaled offset from snippet
                        spreadRadius: 0, // Spread radius is often not scaled
                      ),
                       BoxShadow( // Second shadow as in the original data
                        color: const Color(0x3F000000),
                        blurRadius: scaleWidth(8.30), // Scaled blur radius from snippet
                        offset: Offset(scaleWidth(0), scaleHeight(8.30)), // Scaled offset from snippet
                        spreadRadius: 0, // Spread radius is often not scaled
                      ),
                    ],
                  ),
                  // Content inside the input container - using a TextFormField for actual input
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Email Address', // Placeholder text
                      border: InputBorder.none, // Remove default TextFormField border
                      isDense: true, // Make the input field more compact
                      contentPadding: EdgeInsets.zero, // Remove default content padding
                      hintStyle: TextStyle( // Style for the hint text
                        color: const Color(0xFF1E1E1E).withOpacity(0.6), // Slightly transparent hint text
                        fontSize: scaleFontSize(33.20), // Scaled font size from snippet
                        fontFamily: 'Inter', // Font family from snippet
                        fontWeight: FontWeight.w400, // Font weight from snippet
                        height: 1, // Line height from snippet
                      ),
                    ),
                    style: TextStyle( // Style for the input text
                      color: const Color(0xFF1E1E1E), // Text color from snippet
                      fontSize: scaleFontSize(33.20), // Scaled font size from snippet
                      fontFamily: 'Inter', // Font family from snippet
                      fontWeight: FontWeight.w400, // Font weight from snippet
                      height: 1, // Line height from snippet
                    ),
                    keyboardType: TextInputType.emailAddress, // Set keyboard type
                  ),
                ),
              ),
            ),
            // Send Code Button (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(377), // Scaled X-coordinate from snippet
              top: scaleHeight(1906), // Scaled Y-coordinate from snippet
              child: Container(
                width: scaleWidth(466), // Scaled Width from snippet
                // Height is determined by scaled padding and content
                padding: EdgeInsets.all(scaleWidth(12)), // Scaled Padding from snippet
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: const Color(0xFF2C2C2C), // Background color from the original data
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: scaleWidth(1), // Scaled Border width from snippet
                      color: const Color(0xFF2C2C2C), // Border color from the original data
                    ),
                    borderRadius: BorderRadius.circular(scaleWidth(14.47)), // Scaled Border radius from snippet
                  ),
                ),
                child: Row( // Using Row to center the text
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Send Code',
                      style: TextStyle(
                        color: const Color(0xFFF5F5F5), // Text color from the original data
                        fontSize: scaleFontSize(40), // Scaled font size from snippet
                        fontFamily: 'Inter', // Font family from the original data
                        fontWeight: FontWeight.w400, // Font weight from the original data
                        height: 1, // Line height from the original data
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Back Button Container (positioned and sized using scaled values)
            Positioned(
              left: scaleWidth(223), // Scaled X-coordinate from snippet
              top: scaleHeight(1891), // Scaled Y-coordinate from snippet
              child: Container(
                width: scaleWidth(123), // Scaled Width from snippet
                height: scaleHeight(126), // Scaled Height from snippet
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(), // No specific decoration for the container itself
                // Add your back arrow icon here, e.g., using IconButton or Icon
                child: IconButton( // Using IconButton for a tappable back arrow
                   icon: const Icon(Icons.arrow_back), // Example back arrow icon
                   color: const Color(0xFF2C2C2C), // Icon color
                   iconSize: scaleFontSize(40), // Scaled icon size from snippet
                   onPressed: () {
                     // Navigate back to the previous page (e.g., Login page)
                     Navigator.pop(context);
                   },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
