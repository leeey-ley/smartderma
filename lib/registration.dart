// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smartdermav3/sign_in_page.dart';
import 'dart:math' as math;

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;

  Future<void> _register() async {
    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Create Firebase Auth user
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final user = userCredential.user;
      if (user != null) {
        // Save user details to Firestore
        await _firestore.collection("users").doc(user.uid).set({
          "name": _nameController.text.trim(),
          "email": user.email,
          "role": "user",
          "createdAt": FieldValue.serverTimestamp(),
        });

        if (!mounted) return;
        // Navigate to success page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const RegistrationSuccessfulPage(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    const baseWidth = 411.4;
    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / 896.0;

    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) =>
        value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(color: Color(0xFFFFB4A2)), // background
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(scaleWidth(24)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Name field
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                const SizedBox(height: 12),

                // Email field
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),

                // Password field
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true,
                ),
                const SizedBox(height: 20),

                _isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _register,
                        child: const Text("Register"),
                      ),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignInPage()),
                    );
                  },
                  child: const Text("Already have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
    double scaleFontSize(double value) =>
        value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(color: Color(0xFFFFB4A2)), // background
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
                style: TextStyle(
                  color: Colors.black,
                  fontSize: scaleFontSize(36),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              top: screenHeight * 0.5,
              child: Text(
                'SUCCESSFUL!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: scaleFontSize(36),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              bottom: screenHeight * 0.1,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SignInPage()),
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
