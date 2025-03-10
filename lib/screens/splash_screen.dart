import 'dart:developer';

import 'package:chatty_mobile_app/api/apis.dart';
import 'package:chatty_mobile_app/screens/auth/login_screen.dart';
import 'package:chatty_mobile_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Schedules a delayed function to run after 3 seconds.
    Future.delayed(Duration(seconds: 3), () {
      // To exit full screen after splash
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          systemNavigationBarColor: Colors.white,
          statusBarColor: Colors.deepPurple.shade100));
      if (APIs.auth.currentUser != null) {
        log('\nUser: ${APIs.auth.currentUser}');
        // To navigate to home screen
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        // To navigate to home screen
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const LoginScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        //  Removes the back button from the app bar
        automaticallyImplyLeading: false,
        title: const Text("Welcome to Chatty"),
      ),
      //  Stack: Allows layering multiple widgets on top of each other.
      body: Stack(children: [
        Positioned(
            top: mq.height * .15,
            right: mq.width * .25,
            width: mq.width * .5,
            child: Image.asset('assets/images/app_icon.png')),
        Positioned(
          bottom: mq.height * .15,
          width: mq.width,
          child: const Text(
            "Made by Me with ❤️",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 16, color: Colors.black87, letterSpacing: .5),
          ),
        ),
      ]),
    );
  }
}
