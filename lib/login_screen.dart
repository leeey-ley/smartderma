import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'forgot_password.dart'; // Import the Forgot Password page
import 'smart_derma_register_page.dart'; // Import the Register page
import 'TabScreen.dart'; // Import the TabScreen page

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Base dimensions for scaling (adjust if your design is based on a different size)
    // These values should ideally match the design dimensions from your UI/Figma.
    const baseWidth = 411.4; // Example base width (e.g., a common phone width)
    const baseHeight = 896.0; // Example base height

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
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
            child: Column(
              // Arrange children vertically.
              mainAxisAlignment: MainAxisAlignment.center, // Center content vertically within the column.
              crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch children horizontally to fill the available width.
              children: [
                SizedBox(height: scaleHeight(80)), // Spacing from the top, scaled by height.
                Center( // Center the logo and title horizontally.
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: scaleWidth(150), // Scaled width for the circular logo container.
                        height: scaleHeight(150), // Scaled height for the circular logo container.
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle, // Make the container circular.
                          color: Color(0xFFFCC0AD), // Circle background color.
                        ),
                        child: Center(
                          child: // Replace with your actual logo image or widget if you have one.
                          Image.asset(
                            'assets/images/SmartDermaLogo.png', // Replace with your logo image asset path
                            width: scaleWidth(150), // Scaled image width
                            height: scaleHeight(150), // Scaled image height
                          ),
                        ),
                      ),
                      SizedBox(height: scaleHeight(10)), // Spacing below the logo.
                      Text(
                        'Login',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF79473B), // Text color.
                          fontSize: scaleFontSize(35), // Scaled font size.
                          fontFamily: 'Roboto', // Font family.
                          fontWeight: FontWeight.w800, // Font weight.
                          height: 1.40, // Line height.
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: scaleHeight(60)), // Spacing before the form fields.
                Form(
                  key: _formKey, // Assign the form key for validation.
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch form fields horizontally.
                    children: [
                      // Email Address Input Field
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)), // Scaled vertical padding for the input field.
                        child: TextFormField(
                          controller: _emailController, // Link controller to the text field.
                          keyboardType: TextInputType.emailAddress, // Set keyboard type for email input.
                          decoration: InputDecoration(
                            labelText: 'Email Address', // Label text for the input field.
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)), // Scaled label font size.
                            filled: true, // Enable filling the background color.
                            fillColor: Colors.white, // Background color of the input field.
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(scaleWidth(16.60))), // Scaled border radius.
                            contentPadding: EdgeInsets.symmetric(horizontal: scaleWidth(16), vertical: scaleHeight(12)), // Add content padding.
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)), // Scaled input text font size.
                          validator: (value) {
                            // Basic email validation.
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email address';
                            }
                            if (!value.contains('@')) {
                              return 'Please enter a valid email address';
                            }
                            return null; // Return null if validation passes.
                          },
                        ),
                      ),
                      // Password Input Field
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)), // Scaled vertical padding for the input field.
                        child: TextFormField(
                          controller: _passwordController, // Link controller to the text field.
                          obscureText: _obscurePassword, // Control password visibility.
                          decoration: InputDecoration(
                            labelText: 'Password', // Label text for the input field.
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)), // Scaled label font size.
                            filled: true, // Enable filling the background color.
                            fillColor: Colors.white, // Background color of the input field.
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(scaleWidth(16.60))), // Scaled border radius.
                            contentPadding: EdgeInsets.symmetric(horizontal: scaleWidth(16), vertical: scaleHeight(12)), // Add content padding.
                            suffixIcon: IconButton( // Icon button to toggle password visibility.
                              icon: Icon(
                                _obscurePassword ? Icons.visibility : Icons.visibility_off, // Choose icon based on visibility state.
                                size: scaleFontSize(24), // Scaled icon size.
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword; // Toggle the visibility state.
                                });
                              },
                            ),
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)), // Scaled input text font size.
                          validator: (value) {
                            // Basic password validation.
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null; // Return null if validation passes.
                          },
                        ),
                      ),
                      SizedBox(height: scaleHeight(30)), // Spacing before the login button.
                      // Login Button
                      ElevatedButton(
                        onPressed: () {
                          // Validate the form before attempting to log in.
                          if (_formKey.currentState != null && _formKey.currentState!.validate()) {
                            // If the form is valid, proceed with login (simulated).
                            print('Logging in with: ${_emailController.text}, ${_passwordController.text}');
                            // Navigate to the DashboardPage after successful login.
                            Navigator.pushReplacement( // Use pushReplacement to replace the login page with the dashboard.
                              context,
                              MaterialPageRoute(builder: (context) => const TabscreenPage()), // Navigate to the DashboardPage.
                            );
                          } else {
                            // Show a snackbar if form validation fails.
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please enter valid email and password.')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2C2C2C), // Button background color.
                          padding: EdgeInsets.symmetric(horizontal: scaleWidth(40), vertical: scaleHeight(15)), // Scaled padding for the button.
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(scaleWidth(14.47))), // Scaled border radius for the button.
                        ),
                        child: Text(
                          'Login',
                          style: TextStyle(color: Colors.white, fontSize: scaleFontSize(16)), // Scaled text style for the button text.
                        ),
                      ),
                      SizedBox(height: scaleHeight(20)), // Spacing before the forgot password button.
                      // Forgot Password Button
                      TextButton(
                        onPressed: () {
                          // Navigate to the forgot password page.
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ForgotPasswordPage()), // Navigate to the ForgotPasswordPage.
                          );
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: const Color(0xFF79473B), // Text color.
                            fontSize: scaleFontSize(16), // Scaled font size.
                          ),
                        ),
                      ),
                      SizedBox(height: scaleHeight(40)), // Spacing before the register row.
                      // Register Row (Text and Button)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center, // Center content horizontally in the row.
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(fontSize: scaleFontSize(16)), // Scaled font size.
                          ),
                          TextButton(
                            onPressed: () {
                              // Navigate to the registration page.
                               Navigator.push(
                                 context,
                                 MaterialPageRoute(builder: (context) => const SmartDermaRegisterPage()), // Navigate to the SmartDermaRegisterPage.
                               );
                            },
                            child: Text(
                              'Register',
                              style: TextStyle(
                                color: const Color(0xFF2C2C2C), // Text color.
                                fontWeight: FontWeight.bold, // Bold font weight.
                                fontSize: scaleFontSize(16), // Scaled font size.
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: scaleHeight(40)), // Spacing from the bottom.
              ],
            ),
          ),
        ),
      ),
    );
  }
}
