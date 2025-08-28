import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'smart_derma_register_page.dart';
import 'sign_in_page.dart';

class StartupPage extends StatelessWidget {
  const StartupPage({super.key});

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
            padding: EdgeInsets.symmetric(horizontal: scaleWidth(40)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: scaleHeight(100)),
                Center(
                  child: Container(
                    width: scaleWidth(325),
                    height: scaleHeight(325),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFCC0AD),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/SmartDermaLogo.png',
                        width: scaleWidth(350),
                        height: scaleHeight(350),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: scaleHeight(40)),
                Text(
                  'Welcome to Smart Derma',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF79473B),
                    fontSize: scaleFontSize(40),
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: scaleHeight(80)),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SmartDermaRegisterPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2C2C2C),
                    padding: EdgeInsets.symmetric(vertical: scaleHeight(15)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(scaleWidth(14.47))),
                  ),
                  child: Text(
                    'Register',
                    style:
                        TextStyle(color: Colors.white, fontSize: scaleFontSize(30)),
                  ),
                ),
                SizedBox(height: scaleHeight(20)),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignInPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: scaleHeight(15)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(scaleWidth(14.47)),
                      side: const BorderSide(color: Color(0xFF2C2C2C)),
                    ),
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(
                        color: const Color(0xFF2C2C2C), fontSize: scaleFontSize(30)),
                  ),
                ),
                SizedBox(height: scaleHeight(80)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
