import 'dart:async';
import 'dart:developer';
import 'package:digital_cheque_platform/screen/gradientBackground.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Alias the imports to avoid conflict
import 'package:digital_cheque_platform/screen/services/services.dart' ;
import 'package:google_fonts/google_fonts.dart';

import '../utils/size_config.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late bool _visible;

  @override
  void initState() {
    super.initState();

    _visible = false;
    Timer(const Duration(seconds: 1), () {
      setState(() {
        _visible = true;
      });
    });

    // Navigate to the home screen after 5 seconds
    Timer(const Duration(seconds: 5), () {
      goToHomeScreen();
    });
  }

  Future<void> goToHomeScreen() async {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (BuildContext context) => Service()), // Use 'services' alias
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    SizeConfig().init(context);

    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: AnimatedOpacity(
            opacity: _visible ? 1.0 : 0.0,
            duration: Duration(seconds: 1),
            child: Text(
              "Digital Cheque",
              style:
              GoogleFonts.roboto(
                fontSize: SizeConfig.resizeFont(30),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
