import 'dart:async';
import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
        MaterialPageRoute(builder: (BuildContext context) => Home()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    SizeConfig().init(context);

    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF3F3F3),
                  Color(0xFFF3F3F3),
                ],
              ),
            ),
          ),
          CustomPaint(
            painter: RadialGradientPainter(),
            size: MediaQuery.of(context).size,
          ),
          // Center Logo
          Center(
            child: _logo(),
          ),
        ],
      ),
    );
  }

  Widget _logo() {
    return AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: Duration(seconds: 1),
      child: Text(
        "Digital Cheque",
        style: TextStyle(
          color: Colors.black,
          fontSize: SizeConfig.resizeFont(30),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class RadialGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..shader = RadialGradient(
        center: Alignment(0.8, -0.8), // Adjust as needed
        radius: 0.5,
        colors: [
          Color(0x1CE682D4),
          Colors.transparent,
        ],
        stops: [0.0, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final paint2 = Paint()
      ..shader = RadialGradient(
        center: Alignment(-1.0, 1.0), // Adjust as needed
        radius: 0.8,
        colors: [
          Color(0x33FFD6A4),
          Colors.transparent,
        ],
        stops: [0.0, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint1);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
