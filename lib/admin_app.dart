import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'user_profiles_page.dart';
import 'scan_results_page.dart';
import 'disease_information_page.dart';
import 'logs_feedback_page.dart';
import 'user_list_page.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Derma Admin Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Inter',
      ),
      debugShowCheckedModeBanner: false,
      home: const AdminDashboard(),
    );
  }
}

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});
  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    'User Profiles',
    'Scan Results',
    'Disease Information',
    'Logs / Feedback',
    'Manage Users',
  ];

  final List<IconData> _navIcons = [
    Icons.person,
    Icons.search,
    Icons.science,
    Icons.feedback,
    Icons.manage_accounts,
  ];

  final List<Widget> _pages = const [
    UserProfilesPage(),
    ScanResultsPage(),
    DiseaseInformationPage(),
    LogsFeedbackPage(),
    UserListPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 600;
    final bool isTablet = width >= 600 && width < 1024;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.teal,
        actions: [
          // Show logout only on mobile AppBar
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
              },
            ),
        ],
      ),

      // Main layout
      body: Row(
        children: [
          // Sidebar for Tablet/Desktop
          if (!isMobile)
            Container(
              width: isTablet ? 180 : 220,
              color: const Color(0xFF009688),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(18.0),
                    child: Text(
                      'Smart Derma Admin Dashboard',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  ...List.generate(_titles.length, (i) {
                    return ListTile(
                      leading: Icon(
                        _navIcons[i],
                        color: _selectedIndex == i
                            ? Colors.white
                            : Colors.white70,
                      ),
                      title: Text(
                        _titles[i],
                        style: TextStyle(
                          color: _selectedIndex == i
                              ? Colors.white
                              : Colors.white70,
                        ),
                      ),
                      selected: _selectedIndex == i,
                      selectedTileColor: Colors.teal[700],
                      onTap: () {
                        setState(() => _selectedIndex = i);
                      },
                    );
                  }),
                  const Spacer(),
                  // Show logout only in sidebar for wide screens
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.white),
                    title: const Text(
                      "Logout",
                      style: TextStyle(color: Colors.white),
                    ),
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                    },
                  ),
                ],
              ),
            ),

          // Main Content
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF8BBD0), Color(0xFFFFCCBC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _pages[_selectedIndex],
              ),
            ),
          ),
        ],
      ),

      // Bottom Nav for Mobile
      bottomNavigationBar: isMobile
          ? BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (i) => setState(() => _selectedIndex = i),
              selectedItemColor: Colors.teal,
              unselectedItemColor: Colors.grey,
              items: List.generate(_titles.length, (i) {
                return BottomNavigationBarItem(
                  icon: Icon(_navIcons[i]),
                  label: _titles[i],
                );
              }),
            )
          : null,
    );
  }
}
