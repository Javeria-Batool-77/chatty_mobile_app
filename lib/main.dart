import 'package:chatty_mobile_app/firebase_options.dart';
import 'package:chatty_mobile_app/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

// CBC stands for can be commented
//Global object for device screen size
late Size mq;
void main() {
  // ensures that the Flutter framework is properly initialized before proceeding.
  //It's typically called once at the beginning of your app's entry point
  WidgetsFlutterBinding.ensureInitialized();
  // To enter full screen(meas not showing the bootom bar and status bar)
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  // Orientation Settings to potrait only, retruns a future that why it can cause glitches
  // so we called our runApp and firebase initialization only when this orientation settings is complete.
  SystemChrome.setPreferredOrientations(
          [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown])
      .then((value) {
    _initializeFirebase();
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatty',
      debugShowCheckedModeBanner: false,
      // To not make appbar again and again for each screen.
      theme: ThemeData(
          // Customizes the appearance of app bars for all screens in your app.
          appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(
            color: Colors.black, fontWeight: FontWeight.normal, fontSize: 19),
        backgroundColor: Colors.deepPurple.shade200,
      )),
      home: SplashScreen(),
    );
  }
}

// Function to initialize Firebase.
_initializeFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}
