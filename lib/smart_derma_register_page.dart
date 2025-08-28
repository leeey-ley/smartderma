import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'registration_successful_page.dart';
import 'sign_in_page.dart';

class SmartDermaRegisterPage extends StatefulWidget {
  const SmartDermaRegisterPage({super.key});

  @override
  State<SmartDermaRegisterPage> createState() => _SmartDermaRegisterPageState();
}

class _SmartDermaRegisterPageState extends State<SmartDermaRegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _usernameController = TextEditingController();
  bool _termsAgreed = false;
  bool _privacyPolicyAgreed = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate() ||
        !_termsAgreed ||
        !_privacyPolicyAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields and accept the terms.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Create Firebase Auth account
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim().toLowerCase(),
        password: _passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {
        // 2. Save user details in Firestore with "isFirstTime"
        try {
          await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
            'username': _usernameController.text.trim().isNotEmpty
                ? _usernameController.text.trim()
                : _emailController.text.trim(),
            'email': _emailController.text.trim().toLowerCase(),
            'role': 'user', // default role
            'createdAt': FieldValue.serverTimestamp(),
            'lastLogin': FieldValue.serverTimestamp(),
            'isFirstTime': true, // 👈 mark as first time user
          });
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Firestore error: $e")),
          );
        }

        // 3. Navigate to Success Page
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const RegistrationSuccessfulPage(),
            ),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      String message = "Registration failed. Please try again.";

      if (e.code == 'email-already-in-use') {
        message = "This email is already in use.";
      } else if (e.code == 'weak-password') {
        message = "The password is too weak.";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
      body: SingleChildScrollView(
        child: Container(
          width: screenWidth,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
            child: Column(
              children: [
                SizedBox(height: scaleHeight(50)),
                // Logo
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: scaleWidth(150),
                        height: scaleHeight(150),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFCC0AD),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/images/SmartDermaLogo.png",
                            height: scaleHeight(130),
                          ),
                        ),
                      ),
                      SizedBox(height: scaleHeight(10)),
                      Text(
                        'Smart Derma',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF79473B),
                          fontSize: scaleFontSize(35),
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w800,
                          height: 1.40,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: scaleHeight(40)),

                // Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Username
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)),
                        child: TextFormField(
                          controller: _usernameController,
                          decoration: InputDecoration(
                            labelText: 'Username',
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(scaleWidth(16.60))),
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a username';
                            }
                            return null;
                          },
                        ),
                      ),
                      // Email
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)),
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email Address',
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(scaleWidth(16.60))),
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email address';
                            }
                            if (!value.contains('@')) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                        ),
                      ),
                      // Password
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)),
                        child: TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(scaleWidth(16.60))),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                size: scaleFontSize(24),
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters long';
                            }
                            return null;
                          },
                        ),
                      ),
                      // Confirm Password
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: scaleHeight(8)),
                        child: TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            labelStyle: TextStyle(fontSize: scaleFontSize(18)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(scaleWidth(16.60))),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                size: scaleFontSize(24),
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword;
                                });
                              },
                            ),
                          ),
                          style: TextStyle(fontSize: scaleFontSize(18)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ),

                      SizedBox(height: scaleHeight(20)),

                      // Terms
                      Row(
                        children: [
                          SizedBox(
                            width: scaleWidth(30),
                            height: scaleHeight(30),
                            child: Checkbox(
                              value: _termsAgreed,
                              onChanged: (value) {
                                setState(() {
                                  _termsAgreed = value ?? false;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: scaleWidth(10)),
                          Expanded(
                            child: Text(
                              'I agree to the Terms and Conditions.',
                              style:
                                  TextStyle(fontSize: scaleFontSize(16)),
                            ),
                          ),
                        ],
                      ),
                      // Privacy
                      Row(
                        children: [
                          SizedBox(
                            width: scaleWidth(30),
                            height: scaleHeight(30),
                            child: Checkbox(
                              value: _privacyPolicyAgreed,
                              onChanged: (value) {
                                setState(() {
                                  _privacyPolicyAgreed = value ?? false;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: scaleWidth(10)),
                          Expanded(
                            child: Text(
                              'I have read and accept the Privacy Policy.',
                              style:
                                  TextStyle(fontSize: scaleFontSize(16)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: scaleHeight(30)),

                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _isLoading
                              ? const CircularProgressIndicator()
                              : ElevatedButton(
                                  onPressed: _registerUser,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2C2C2C),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: scaleWidth(40),
                                        vertical: scaleHeight(15)),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            scaleWidth(14.47))),
                                  ),
                                  child: Text(
                                    'Register',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: scaleFontSize(16)),
                                  ),
                                ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const SignInPage()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2C2C2C),
                              padding: EdgeInsets.symmetric(
                                  horizontal: scaleWidth(40),
                                  vertical: scaleHeight(15)),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(scaleWidth(14.47))),
                            ),
                            child: Text(
                              'Login',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: scaleFontSize(16)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: scaleHeight(40)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
