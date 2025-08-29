import 'package:flutter/material.dart';
import 'dart:async';

import 'sign_in_page.dart';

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
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const SignInPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/pdp_logo.jpg', height: 72),
            const SizedBox(width: 12),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: 'PDP\n',
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: 'Academy',
                    style: TextStyle(color: Color(0xFF1EAD3C)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
