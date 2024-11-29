import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topRight,
                radius: 0.663, // 66.97% in CSS
                colors: [
                  Color.fromRGBO(176, 48, 153, 0.00).withOpacity(0.1),
                  Color.fromRGBO(176, 48, 153, 0.00),
                ],
                stops: [0.1, 1.0],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.bottomLeft,
                radius: 0.9,
                colors: [
                  Color.fromRGBO(255, 214, 164, 0.70).withOpacity(0.4),
                  Color.fromRGBO(176, 48, 153, 0.02),
                ],
              ),
            ),
          ),
        ),
        child,
        // if (false)
        if (false)
          Opacity(
            opacity: 0.3, // Adjust opacity as needed
            child: Container(
              color: Colors.black, // Black with opacity
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),

          ),
      ],
    );
  }
}
