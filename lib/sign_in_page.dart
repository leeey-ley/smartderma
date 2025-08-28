import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math' as math;

import 'forgot_password.dart';
import 'smart_derma_register_page.dart';
import 'tutorial.dart';
import 'user_app.dart';
import 'admin_app.dart'; // Make sure you import your AdminApp here

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);

    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {
        // Update lastLogin in Firestore
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({'lastLogin': DateTime.now().toString()});

        if (!mounted) return;

        // Fetch user document to check first-time and role
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        final data = userDoc.data() as Map<String, dynamic>?;

        if (data != null && data['isFirstTime'] == true) {
          // Navigate to Tutorial page if first time
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => TutorialPage(userId: user.uid),
            ),
          );
        } else {
          // Navigate based on role
          final role = data?['role'] ?? 'user';
          if (role == 'admin') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const AdminApp()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const UserApp()),
            );
          }
        }
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String message = 'Login failed. Please try again.';
      if (e.code == 'user-not-found') message = 'No user found for that email.';
      if (e.code == 'wrong-password') message = 'Wrong password.';
      if (e.code == 'invalid-credential') message = 'Invalid email or password.';
      if (e.code == 'too-many-requests') {
        message = 'Too many attempts. Try later.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unexpected error. Please try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    const baseWidth = 411.4;
    const baseHeight = 896.0;

    final double widthScaleFactor = screenWidth / baseWidth;
    final double heightScaleFactor = screenHeight / baseHeight;

    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;
    double scaleFontSize(double value) =>
        value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: screenWidth,
          height: screenHeight,
          decoration: const BoxDecoration(
            color: Color(0xFFFFB4A2),
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: scaleHeight(80)),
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
                            'assets/images/SmartDermaLogo.png',
                            width: scaleWidth(150),
                            height: scaleHeight(150),
                          ),
                        ),
                      ),
                      SizedBox(height: scaleHeight(10)),
                      Text(
                        'Sign In',
                        style: TextStyle(
                          color: const Color(0xFF79473B),
                          fontSize: scaleFontSize(35),
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w800,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: scaleHeight(60)),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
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
                                  BorderRadius.circular(scaleWidth(16.60)),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: scaleWidth(16),
                              vertical: scaleHeight(12),
                            ),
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
                                  BorderRadius.circular(scaleWidth(16.60)),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: scaleWidth(16),
                              vertical: scaleHeight(12),
                            ),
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
                              return 'Password too short';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: scaleHeight(30)),
                      _isLoading
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: _signIn,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2C2C2C),
                                padding: EdgeInsets.symmetric(
                                  horizontal: scaleWidth(40),
                                  vertical: scaleHeight(15),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(scaleWidth(14.47)),
                                ),
                              ),
                              child: Text(
                                'Sign In',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: scaleFontSize(16),
                                ),
                              ),
                            ),
                      SizedBox(height: scaleHeight(20)),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ForgotPassword(),
                            ),
                          );
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: const Color(0xFF79473B),
                            fontSize: scaleFontSize(16),
                          ),
                        ),
                      ),
                      SizedBox(height: scaleHeight(40)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(fontSize: scaleFontSize(16)),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SmartDermaRegisterPage(),
                                ),
                              );
                            },
                            child: Text(
                              'Register',
                              style: TextStyle(
                                color: const Color(0xFF2C2C2C),
                                fontWeight: FontWeight.bold,
                                fontSize: scaleFontSize(16),
                              ),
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
