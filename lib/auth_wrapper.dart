import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'sign_in_page.dart'; // Page for login/register
import 'admin_app.dart';   // Page for admin dashboard
import 'user_app.dart';    // Page for normal user
import 'tutorial.dart';    // Page for first-time users tutorial

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    _handleAuth();
  }

  Future<void> _handleAuth() async {
    try {
      final user = _auth.currentUser;
      debugPrint("AuthWrapper: current user = $user");

      // Not logged in → go to SignInPage
      if (user == null) {
        _navigateReplacement(const SignInPage());
        return;
      }

      // Logged in → fetch Firestore record
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      debugPrint("AuthWrapper: Firestore doc exists = ${doc.exists}, data = ${doc.data()}");

      if (!doc.exists || doc.data() == null) {
        await _auth.signOut();
        _navigateReplacement(const SignInPage());
        return;
      }

      final data = doc.data() as Map<String, dynamic>;

      // Safe type checks
      final role = (data['role'] is String) ? data['role'] as String : 'user';
      final isFirstTime = (data['isFirstTime'] is bool) ? data['isFirstTime'] as bool : true;

      debugPrint("AuthWrapper: role = $role, isFirstTime = $isFirstTime");

      // Navigate based on role & first-time flag
      if (role == 'admin') {
        _navigateReplacement(const AdminApp());
      } else {
        if (isFirstTime) {
          _navigateReplacement(TutorialPage(userId: user.uid));
        } else {
          _navigateReplacement(const UserApp());
        }
      }
    } catch (e, stack) {
      debugPrint("AuthWrapper ERROR: $e\n$stack");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("AuthWrapper error: $e")),
        );
      }
    }
  }

  void _navigateReplacement(Widget page) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => page),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show loading while checking auth & Firestore
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
