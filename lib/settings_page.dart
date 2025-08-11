import 'package:flutter/material.dart';
import 'dart:math' as math; // Assuming DashboardPage is in this file or adjust the import path
import 'startup_page.dart'; // Import your StartupPage widget
import 'package:smartdermav3/dashboard.dart';
import 'package:smartdermav3/scanpage.dart';

// This is the SettingsPage widget, designed to be responsive using MediaQuery.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Base dimensions for scaling. Using the dimensions from your provided Figma snippet (1080x2400) as the base.
    // This means that a position/size of X in the Figma will be scaled by screenWidth / 1080 and screenHeight / 2400.
    const baseWidth = 1080.0;
    const baseHeight = 2400.0;

    // Calculate scaling factors based on current screen size relative to base dimensions.
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / baseHeight;

    // Helper functions for scaling dimensions and font sizes.
    // We use the minimum of width and height scale factors for font size to prevent text from becoming too large or small
    // in extreme aspect ratios.
    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    // Define the height of the bottom navigation bar
    final double bottomBarHeight = scaleHeight(100); // Using the same scaled height as the bottom bar container


    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          color: Color(0xFFFFB4A2), // Background color from the Figma snippet
        ),
        child: Stack(
          children: [
            // --- Scrollable Content Area ---
            // Position the SingleChildScrollView to occupy the space above the bottom bar
            Positioned(
              top: 0, // Start from the top of the Stack
              left: 0,
              right: 0,
              bottom: bottomBarHeight, // End above the bottom navigation bar
              child: SingleChildScrollView(
                child: Column( // Use a Column to arrange content vertically
                  crossAxisAlignment: CrossAxisAlignment.start, // Align content to the start
                  children: [
                    // Header Area (using Stack for positioned elements within the Column)
                    SizedBox(
                       // Give the header Stack a defined height (adjust as needed)
                       // This height should accommodate the positioned elements within it.
                       height: scaleHeight(400), // Example height, adjust based on your design
                       child: Stack(
                         children: [
                            // Darker pink top background section (positioned and sized using scaled values)
                            Positioned(
                              left: scaleWidth(0),
                              top: scaleHeight(0),
                              child: Container(
                                width: screenWidth, // Make it span the full width of the screen
                                height: scaleHeight(268), // Scaled height from snippet
                                decoration: const BoxDecoration(color: Color(0xFFB5828C)), // Color from snippet
                              ),
                            ),
                             // Oval shape in the top right (positioned and sized using scaled values)
                            Positioned(
                              right: scaleWidth(0), // Adjusted position to be on the right edge
                              top: scaleHeight(100), // Adjusted top position to be slightly lower
                              child: Container(
                                width: scaleWidth(300), // Adjusted Width for a more pronounced oval
                                height: scaleHeight(300), // Adjusted Height for a more pronounced oval
                                decoration: const ShapeDecoration(
                                  color: Color.fromARGB(255, 243, 164, 144), // Color from snippet
                                  shape: OvalBorder(), // Oval shape
                                ),
                              ),
                            ),
                             // Placeholder for content within the top right oval (positioned and sized using scaled values)
                             // This is where you might put a profile icon or image as seen in the image.
                            Positioned(
                              right: scaleWidth(70), // Adjusted position to be centered in the oval
                              top: scaleHeight(170), // Adjusted top position to be centered in the oval
                              child: SizedBox(
                                width: scaleWidth(160), // Adjusted Width
                                height: scaleHeight(160), // Adjusted Height
                                // Replace with your actual content, e.g., an Icon or CircleAvatar for the profile picture/icon
                                child: Center(
                                     child: Icon( // Placeholder person icon
                                       Icons.person,
                                       size: scaleFontSize(80), // Scaled icon size
                                       color: Colors.white, // Icon color
                                     ),
                                  ),
                                ),
                              ),
                              // "SETTINGS" text (positioned and sized using scaled values)
                              Positioned(
                                left: scaleWidth(22), // Scaled X-coordinate from snippet
                                top: scaleHeight(171), // Scaled Y-coordinate from snippet
                                child: SizedBox(
                                  width: scaleWidth(466), // Scaled Width from snippet
                                  height: scaleHeight(93), // Scaled Height from snippet
                                  child: Text(
                                    'SETTINGS', // Changed text to SETTINGS
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.black, // Text color from snippet
                                      fontSize: scaleFontSize(50), // Scaled font size from snippet
                                      fontFamily: 'Inter', // Font family from snippet
                                      fontWeight: FontWeight.w400, // Font weight from snippet
                                      height: 0.98, // Line height from snippet
                                    ),
                                  ),
                                ),
                              ),
                               // Logo in the top left corner (removed as requested)
                               // Positioned(
                               //   left: scaleWidth(20), // Adjust left padding as needed
                               //   top: scaleHeight(50), // Adjust top padding as needed
                               //   child: Image.asset(
                               //     'assets/images/SmartDermaLogo.png', // Replace with your actual logo image asset path
                               //     width: scaleWidth(150), // Scaled width for the logo (adjust as needed)
                               //     height: scaleHeight(150), // Scaled height for the logo (adjust as needed)
                               //     fit: BoxFit.contain, // Adjust fit based on your logo's aspect ratio
                               //   ),
                               // ),
                         ],
                       ),
                    ),

                    SizedBox(height: scaleHeight(30)), // Spacing below header

                    // Account Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Account',
                            style: TextStyle(
                              fontSize: scaleFontSize(40),
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2C2C2C),
                            ),
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsListItem(
                            text: 'Change Email',
                            onTap: () {
                              print('Change Email tapped');
                              // TODO: Implement navigation or action for Change Email
                            },
                            scaleWidth: scaleWidth,
                            scaleHeight: scaleHeight,
                            scaleFontSize: scaleFontSize,
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsListItem(
                            text: 'Change Password',
                            onTap: () {
                              print('Change Password tapped');
                              // TODO: Implement navigation or action for Change Password
                            },
                            scaleWidth: scaleWidth,
                            scaleHeight: scaleHeight,
                            scaleFontSize: scaleFontSize,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: scaleHeight(30)), // Spacing between sections

                    // Notification Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notification',
                            style: TextStyle(
                              fontSize: scaleFontSize(40),
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2C2C2C),
                            ),
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsNotificationItem(
                             text: 'On/Off',
                             scaleWidth: scaleWidth,
                             scaleHeight: scaleHeight,
                             scaleFontSize: scaleFontSize,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: scaleHeight(30)), // Spacing between sections

                    // About Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About',
                            style: TextStyle(
                              fontSize: scaleFontSize(40),
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2C2C2C),
                            ),
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsListItem(
                            text: 'Terms and Condition',
                            onTap: () {
                              print('Terms and Condition tapped');
                              // TODO: Implement navigation or action for Terms and Condition
                            },
                            scaleWidth: scaleWidth,
                            scaleHeight: scaleHeight,
                            scaleFontSize: scaleFontSize,
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsListItem(
                            text: 'Privacy Policy',
                            onTap: () {
                              print('Privacy Policy tapped');
                              // TODO: Implement navigation or action for Privacy Policy
                            },
                            scaleWidth: scaleWidth,
                            scaleHeight: scaleHeight,
                            scaleFontSize: scaleFontSize,
                          ),
                          SizedBox(height: scaleHeight(10)),
                          SettingsListItem(
                            text: 'About us',
                            onTap: () {
                              print('About us tapped');
                              // TODO: Implement navigation or action for About us
                            },
                            scaleWidth: scaleWidth,
                            scaleHeight: scaleHeight,
                            scaleFontSize: scaleFontSize,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: scaleHeight(40)), // Increased spacing before Logout button

                    // Logout Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
                      child: Center( // Center the button horizontally
                        child: ElevatedButton(
                          onPressed: () {
                            print('Logout button tapped');
                            // Navigate to the StartupPage and remove all previous routes
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => StartupPage()), // Navigate to StartupPage
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFB5828C), // Background color matching the theme
                            padding: EdgeInsets.symmetric(
                              horizontal: scaleWidth(50), // Horizontal padding
                              vertical: scaleHeight(15), // Vertical padding
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(scaleWidth(30)), // Rounded corners
                            ),
                          ),
                          child: Text(
                            'Logout',
                            style: TextStyle(
                              fontSize: scaleFontSize(35), // Scaled font size
                              color: Colors.white, // White text color
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),


                    // Add padding at the bottom of the scrollable content
                    // to make sure the last items are not hidden by the bottom bar
                     SizedBox(height: scaleHeight(20)), // Add some padding at the very bottom
                  ],
                ),
              ),
            ),
          ]),
      ),
    );
  }
}

// Helper widget for list items in Settings
class SettingsListItem extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double Function(double) scaleWidth;
  final double Function(double) scaleHeight;
  final double Function(double) scaleFontSize;

  const SettingsListItem({
    super.key,
    required this.text,
    required this.onTap,
    required this.scaleWidth,
    required this.scaleHeight,
    required this.scaleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity, // Make the width take up all available space
        // Removed fixed width to allow expansion
        // width: scaleWidth(627), // Example width based on your image
        height: scaleHeight(124), // Example height based on your image
        margin: EdgeInsets.symmetric(vertical: scaleHeight(5)), // Add some vertical margin between items
        padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)), // Add some padding
        decoration: BoxDecoration(
          color: Colors.white, // White background
          borderRadius: BorderRadius.circular(scaleWidth(16.6)), // Rounded corners
          boxShadow: [ // Optional shadow
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              offset: Offset(0, scaleHeight(8.3)),
              blurRadius: scaleWidth(8.3),
            ),
          ],
        ),
        alignment: Alignment.centerLeft, // Align text to the left
        child: Text(
          text,
          style: TextStyle(
            fontSize: scaleFontSize(33.2),
            color: const Color(0xFF303030),
          ),
        ),
      ),
    );
  }
}

// Helper widget for the Notification toggle item
class SettingsNotificationItem extends StatefulWidget {
   final String text;
   final double Function(double) scaleWidth;
   final double Function(double) scaleHeight;
   final double Function(double) scaleFontSize;

  const SettingsNotificationItem({
    super.key,
    required this.text,
    required this.scaleWidth,
    required this.scaleHeight,
    required this.scaleFontSize,
  });

  @override
  _SettingsNotificationItemState createState() => _SettingsNotificationItemState();
}

class _SettingsNotificationItemState extends State<SettingsNotificationItem> {
  bool _isNotificationEnabled = true; // Initial state of the toggle

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Make the width take up all available space
      // Removed fixed width to allow expansion
      // width: widget.scaleWidth(627), // Example width
      height: widget.scaleHeight(124), // Example height
      margin: EdgeInsets.symmetric(vertical: widget.scaleHeight(5)), // Add some vertical margin
      padding: EdgeInsets.symmetric(horizontal: widget.scaleWidth(20)), // Add some padding
      decoration: BoxDecoration(
        color: Colors.white, // White background
        borderRadius: BorderRadius.circular(widget.scaleWidth(16.6)), // Rounded corners
        boxShadow: [ // Optional shadow
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: Offset(0, widget.scaleHeight(8.3)),
            blurRadius: widget.scaleWidth(8.3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Space out text and toggle
        children: [
          Text(
            widget.text,
            style: TextStyle(
              fontSize: widget.scaleFontSize(33.2),
              color: const Color(0xFF303030),
            ),
          ),
          Switch(
            value: _isNotificationEnabled,
            onChanged: (bool newValue) {
              setState(() {
                _isNotificationEnabled = newValue;
              });
              print('Notification toggled: $_isNotificationEnabled');
              // TODO: Implement actual notification toggle logic
            },
             activeColor: const Color(0xFFB5828C), // Color when the switch is on
          ),
        ],
      ),
    );
  }
}

class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  int myIndex = 0;
  List<Widget> widgetList = const [
    DashboardPage(),
    ScanPage(),//const Center(child: Text('Home Page')),
    SettingsPage(),//const Center(child: Text('Settings Page')),
    //const Center(child: Text('Profile Page')),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: widgetList[myIndex],
        ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: myIndex,
        backgroundColor: Color.fromARGB(181, 243, 164, 144),
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.camera), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          
        ],
      ),
    );
  }
}
