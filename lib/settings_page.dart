import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smartdermav3/startup_page.dart';
import 'dashboard.dart';
import 'cloudinary_service.dart';

class MainAppPage extends StatefulWidget {
  const MainAppPage({super.key});

  @override
  State<MainAppPage> createState() => _MainAppPageState();
}

class _MainAppPageState extends State<MainAppPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),

    const SettingsPage(), // Will handle itself without another nav bar
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color.fromARGB(181, 243, 164, 144),
        onTap: (index) {
          setState(() => _currentIndex = index);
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

// ---------------------- Settings Page -----------------------
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  double screenWidth = 0;
  double screenHeight = 0;
  late double widthScaleFactor;
  late double heightScaleFactor;
  late double Function(double) scaleWidth;
  late double Function(double) scaleHeight;
  late double Function(double) scaleFontSize;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  File? _profileImage;
  String? _profileImageUrl;
  bool _isNotificationEnabled = true;

  final CloudinaryService _cloudinaryService = CloudinaryService();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(user.uid).get();
      if (userDoc.exists) {
        setState(() {
          _profileImageUrl = userDoc['profileImage'] ?? null;
          _isNotificationEnabled = userDoc['notification'] ?? true;
        });
      }
    }
  }

  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      File image = File(pickedFile.path);
      setState(() => _profileImage = image);

      String? uploadedUrl = await _cloudinaryService.uploadImage(image);
      if (uploadedUrl != null) {
        await _saveProfileImageUrl(uploadedUrl);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to upload image')));
      }
    }
  }

  Future<void> _saveProfileImageUrl(String url) async {
    User? user = _auth.currentUser;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).update({
        'profileImage': url,
      });
      setState(() {
        _profileImageUrl = url;
      });
    }
  }

  Future<void> _changeEmail() async {
    User? user = _auth.currentUser;
    TextEditingController emailController = TextEditingController();
    if (user != null) {
      await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Change Email'),
            content: TextField(
              controller: emailController,
              decoration: const InputDecoration(hintText: "New Email"),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  try {
                    await user.updateEmail(emailController.text.trim());
                    await _firestore
                        .collection('users')
                        .doc(user.uid)
                        .update({'email': emailController.text.trim()});
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Email updated successfully')));
                  } catch (e) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text('Error: $e')));
                  }
                },
                child: const Text('Save'),
              ),
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel')),
            ],
          );
        },
      );
    }
  }

  Future<void> _changePassword() async {
    User? user = _auth.currentUser;
    TextEditingController passwordController = TextEditingController();
    if (user != null) {
      await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Change Password'),
            content: TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(hintText: "New Password"),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  try {
                    await user.updatePassword(passwordController.text.trim());
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Password updated successfully')));
                  } catch (e) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text('Error: $e')));
                  }
                },
                child: const Text('Save'),
              ),
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel')),
            ],
          );
        },
      );
    }
  }

  void _toggleNotification(bool value) async {
    setState(() => _isNotificationEnabled = value);
    User? user = _auth.currentUser;
    if (user != null) {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .update({'notification': value});
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content:
              Text(value ? 'Notifications are ON' : 'Notifications are OFF')));
    }
  }

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    widthScaleFactor = screenWidth / 1080.0;
    heightScaleFactor = screenHeight / 2400.0;
    scaleWidth = (double value) => value * widthScaleFactor;
    scaleHeight = (double value) => value * heightScaleFactor;
    scaleFontSize =
        (double value) => value * math.min(widthScaleFactor, heightScaleFactor);

    return Scaffold(
      backgroundColor: const Color(0xFFFFB4A2),
      body: buildSettingsContent(),
    );
  }

  Widget buildSettingsContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: screenWidth,
            height: scaleHeight(300),
            color: const Color(0xFFB5828C),
            child: Stack(
              children: [
                Positioned(
                  right: scaleWidth(30),
                  top: scaleHeight(40),
                  child: GestureDetector(
                    onTap: _pickProfileImage,
                    child: CircleAvatar(
                      radius: scaleWidth(70),
                      backgroundColor: Colors.white,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!)
                          : _profileImageUrl != null
                              ? NetworkImage(_profileImageUrl!) as ImageProvider
                              : null,
                      child: (_profileImage == null && _profileImageUrl == null)
                          ? Icon(Icons.person,
                              size: scaleFontSize(70), color: Colors.white)
                          : null,
                    ),
                  ),
                ),
                Positioned(
                  left: scaleWidth(20),
                  top: scaleHeight(60),
                  child: Text('SETTINGS',
                      style: TextStyle(
                          fontSize: scaleFontSize(50),
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SettingsCard(
            title: 'Account',
            children: [
              SettingsListItem(
                  text: 'Change Email',
                  onTap: _changeEmail,
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
              SettingsListItem(
                  text: 'Change Password',
                  onTap: _changePassword,
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
            ],
            scaleWidth: scaleWidth,
            scaleHeight: scaleHeight,
            scaleFontSize: scaleFontSize,
          ),
          const SizedBox(height: 20),
          SettingsCard(
            title: 'Notifications',
            children: [
              SettingsNotificationItem(
                  isNotificationEnabled: _isNotificationEnabled,
                  toggleNotification: _toggleNotification,
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
            ],
            scaleWidth: scaleWidth,
            scaleHeight: scaleHeight,
            scaleFontSize: scaleFontSize,
          ),
          const SizedBox(height: 20),
          SettingsCard(
            title: 'About',
            children: [
              SettingsListItem(
                  text: 'Terms and Conditions',
                  onTap: () {},
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
              SettingsListItem(
                  text: 'Privacy Policy',
                  onTap: () {},
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
              SettingsListItem(
                  text: 'About Us',
                  onTap: () {},
                  scaleWidth: scaleWidth,
                  scaleHeight: scaleHeight,
                  scaleFontSize: scaleFontSize),
            ],
            scaleWidth: scaleWidth,
            scaleHeight: scaleHeight,
            scaleFontSize: scaleFontSize,
          ),
          const SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
            child: ElevatedButton(
              onPressed: () async {
                await _auth.signOut();
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => const StartupPage()));
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB5828C),
                  padding: EdgeInsets.symmetric(
                      horizontal: scaleWidth(50), vertical: scaleHeight(15)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(scaleWidth(30)))),
              child: Text('Logout',
                  style: TextStyle(
                      fontSize: scaleFontSize(35), fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// ----------------------- Widgets ----------------------------
class SettingsCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final double Function(double) scaleWidth;
  final double Function(double) scaleHeight;
  final double Function(double) scaleFontSize;

  const SettingsCard({
    super.key,
    required this.title,
    required this.children,
    required this.scaleWidth,
    required this.scaleHeight,
    required this.scaleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: scaleWidth(20)),
      padding: EdgeInsets.all(scaleWidth(20)),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleWidth(20)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: scaleWidth(10),
                offset: Offset(0, scaleHeight(5)))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: scaleFontSize(40), fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...children
        ],
      ),
    );
  }
}

class SettingsListItem extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double Function(double) scaleWidth;
  final double Function(double) scaleHeight;
  final double Function(double) scaleFontSize;

  const SettingsListItem(
      {super.key,
      required this.text,
      required this.onTap,
      required this.scaleWidth,
      required this.scaleHeight,
      required this.scaleFontSize});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
            horizontal: scaleWidth(20), vertical: scaleHeight(15)),
        margin: EdgeInsets.symmetric(vertical: scaleHeight(5)),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(scaleWidth(15)),
        ),
        child: Text(text,
            style: TextStyle(
                fontSize: scaleFontSize(32), fontWeight: FontWeight.w500)),
      ),
    );
  }
}

class SettingsNotificationItem extends StatelessWidget {
  final bool isNotificationEnabled;
  final Function(bool) toggleNotification;
  final double Function(double) scaleWidth;
  final double Function(double) scaleHeight;
  final double Function(double) scaleFontSize;

  const SettingsNotificationItem({
    super.key,
    required this.isNotificationEnabled,
    required this.toggleNotification,
    required this.scaleWidth,
    required this.scaleHeight,
    required this.scaleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Notifications',
            style: TextStyle(
                fontSize: scaleFontSize(32), fontWeight: FontWeight.w500)),
        Switch(
            value: isNotificationEnabled,
            onChanged: toggleNotification,
            activeColor: const Color(0xFFB5828C)),
      ],
    );
  }
}
