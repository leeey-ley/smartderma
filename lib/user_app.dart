import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'settings_page.dart';
import 'tutorial.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_scan_page.dart';
class UserApp extends StatelessWidget {
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Derma App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const UserStartupWrapper(),
    );
  }
}

/// Decides whether to show Tutorial or User Navigation
class UserStartupWrapper extends StatelessWidget {
  const UserStartupWrapper({super.key});

  Future<bool> _checkFirstTime() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) return false;

    final data = doc.data() as Map<String, dynamic>;
    return data['isFirstTime'] ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkFirstTime(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData && snapshot.data == true) {
          // Go to tutorial if first time
          return TutorialPage(userId: FirebaseAuth.instance.currentUser!.uid);
        } else {
          // Otherwise, go to main user navigation
          return const UserNavigation();
        }
      },
    );
  }
}

class UserNavigation extends StatefulWidget {
  const UserNavigation({super.key});

  @override
  State<UserNavigation> createState() => _UserNavigationState();
}

class _UserNavigationState extends State<UserNavigation> {
  int myIndex = 0;
  List<Widget> widgetList = const [
    DashboardPage(),
    ScanPage(),
    SettingsPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetList[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: myIndex,
        backgroundColor: const Color.fromARGB(181, 243, 164, 144),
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
