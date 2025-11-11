import 'package:flutter/material.dart';
import 'package:myplaces/mainscreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white
          ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 200, 0, 0),
              child: Image.asset('assets/images/malaysia.png'),
            ),
            SizedBox(height: 10),
            Text(
              "MyMalaysia",
              style: TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.w800,
                color: const Color.fromARGB(169, 76, 175, 79),
                letterSpacing: 1.3,
                height: 1
              ),
            ),
            Text(
              "Discover, Snap, Enjoy Malaysia",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 9, 69, 63),
                height: 1
                ),
            ),
            Spacer(),
            SizedBox(
              height: 5,
              width: 300,
              child: LinearProgressIndicator(
                color: Colors.teal,
                ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
