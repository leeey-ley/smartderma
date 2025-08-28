import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_app.dart';

class TutorialPage extends StatefulWidget {
  final String userId; // 👈 coming from AuthWrapper

  const TutorialPage({super.key, required this.userId});

  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      "image": "assets/images/SmartDermaLogo.png",
      "title": "Welcome to SmartDerma!",
      "desc": "Easily register an account to start using SmartDerma."
    },
    {
      "image": "assets/images/background.png",
      "title": "Scan Your Skin",
      "desc": "Upload an image of your skin condition for instant AI analysis."
    },
    {
      "image": "assets/images/background.png",
      "title": "Get Your Results",
      "desc": "Receive diagnosis, symptoms, and condition details in seconds."
    },
    {
      "image": "assets/images/background.png",
      "title": "Safe & Secure",
      "desc": "Your data is kept private and secure in compliance with data laws."
    },
  ];

  /// ✅ Called when the user finishes the tutorial
  Future<void> _completeTutorial() async {
    try {
      // 🔥 Update Firestore: mark tutorial as done
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .update({'isFirstTime': false});

      if (!mounted) return;

      // 🧭 Navigate to UserApp directly
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const UserApp()),
      );
    } catch (e) {
      debugPrint("Error updating Firestore: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to complete tutorial")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    const baseWidth = 1080.0;
    const baseHeight = 2400.0;

    final widthScaleFactor = screenWidth / baseWidth;
    final heightScaleFactor = screenHeight / baseHeight;

    double scaleWidth(double value) => value * widthScaleFactor;
    double scaleHeight(double value) => value * heightScaleFactor;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        page["image"]!,
                        width: scaleWidth(400),
                        height: scaleHeight(400),
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(scaleWidth(50)),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              page["title"]!,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              page["desc"]!,
                              style: const TextStyle(fontSize: 18),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: const EdgeInsets.all(4),
                  width: _currentPage == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_currentPage == _pages.length - 1) {
                  _completeTutorial(); // ✅ Finish tutorial
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Text(
                _currentPage == _pages.length - 1 ? "Get Started" : "Next",
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
