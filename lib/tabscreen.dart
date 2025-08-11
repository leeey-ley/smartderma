import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'scanpage.dart';
import 'settings_page.dart';

void main() {
  runApp(MaterialApp(
    title: 'Smart Derma App',
    theme: ThemeData(
      primarySwatch: Colors.blue,
    ),
    home: const TabscreenPage(),
  ));
}

class TabscreenPage extends StatefulWidget {
  const TabscreenPage({super.key});

  @override
  State<TabscreenPage> createState() => _TabscreenState();
}

class _TabscreenState extends State<TabscreenPage> {
  int myIndex = 0;

  final List<Widget> widgetList = const [
    DashboardPage(),
    ScanPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetList[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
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