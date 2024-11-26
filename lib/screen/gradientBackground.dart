import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Linear gradient background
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
        // Radial gradients
        CustomPaint(
          painter: RadialGradientPainter(),
          size: MediaQuery.of(context).size,
        ),
        // Child content
        child,
      ],
    );
  }
}

class RadialGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..shader = RadialGradient(
        center: Alignment(1.2, -0.9), // Adjust as needed
        radius: 0.5,
        colors: [
          Color(0x1CE454D2),
          Color(0xFFF6E87B),
          Color(0x1CE454D2),
        ],
        stops: [0.1, 0.9,0.2]
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final paint2 = Paint()
      ..shader = RadialGradient(
        center: Alignment(-1.0, 1.0),
        radius: 0.8,
        colors: [
          Color(0x33FFD6A4),
          Color(0xFF031742),
          Color(0x33FeD6A4),
        ],
          stops: [0.1, 0.9,0.2]
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint1);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// import 'package:flutter/material.dart';
//
// class GradientBackground extends StatelessWidget {
//   final Widget child;
//
//   const GradientBackground({required this.child, Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // Linear gradient background
//         Container(
//           decoration: BoxDecoration(
//             gradient: RadialGradient(
//               center: const Alignment(-0.8, 1.2), // Bottom-left corner
//               radius: 1.0,
//               colors: [
//                 const Color(0xFFD6A433),
//                 const Color(0xB0309900),
//                 const Color(0xFFECE9E9),
//               ],
//               stops: const [0.1, 0.6, 1],
//             ),
//           ),
//           child: child,
//         ),
//         Container(
//           decoration: BoxDecoration(
//             gradient: RadialGradient(
//               center: const Alignment(-0.8, -1.2), // Bottom-left corner
//               radius: 1.0,
//               colors: [
//                 const Color(0xFFD6A433),
//                 const Color(0xB0309900),
//                 const Color(0xFFECE9E9),
//               ],
//               stops: const [0.1, 0.6, 1],
//             ),
//           ),
//           child: child,
//         ),
//
//       ],
//     );
//   }
// }

