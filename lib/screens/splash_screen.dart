import 'package:flutter/material.dart';
import 'package:flutter_app_day1/screens/layout_lab_screen.dart';
import 'package:flutter_app_day1/screens/login_screen.dart';
import 'package:flutter_app_day1/screens/menu_screen.dart';
import 'package:flutter_app_day1/screens/ui_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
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
            Image.asset(
              "assets/images/pln.png",
              scale: 20,
            ),
            SizedBox(height: 20,),
            CircularProgressIndicator(color: Colors.blue,)
          ],
        ),
      ),
    );
  }
}
