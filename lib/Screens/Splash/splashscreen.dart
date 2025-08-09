import 'dart:async';
import 'package:flutter/material.dart';
import 'package:untitled1/Screens/Login/Loginscreen.dart';
import '../../widgets/uihelper.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Loginscreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: UiHelper.customImage(
                imgurl: "instagram.png",
                width: 80,
                height: 80,
              ),
            ),
            const SizedBox(height: 10),
            UiHelper.customImage(imgurl: "logo(3).png", width: 35 ,height: 4), //
          ],
        ),
      ),
    );
  }
}
