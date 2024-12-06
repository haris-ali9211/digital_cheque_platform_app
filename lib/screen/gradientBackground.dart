import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topRight,
                  radius: 0.663, // 66.97% in CSS
                  colors: [
                    Color.fromRGBO(176, 48, 153, 0.20),
                    Color.fromRGBO(176, 48, 153, 0.01),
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
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// class GradientBackground extends StatelessWidget {
//   final Widget child;
//
//   const GradientBackground({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: <Widget>[
//         Positioned.fill(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: RadialGradient(
//                 center: Alignment.topRight,
//                 radius: 0.6, // 66.97% in CSS
//                 colors: [
//                   Color(0xFFEDD8E6), // Your custom color
//                   Color.fromRGBO(255, 249, 247, 1.0), // White color with 11% opacity
//                 ],
//                 // stops: [0.0, 0.7],
//               ),
//             ),
//           ),
//         ),
//         Positioned.fill(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: RadialGradient(
//                 center: Alignment.bottomLeft,
//                 radius: 0.9,
//                 colors: [
//                   Color.fromRGBO(255, 214, 164, 0.70).withOpacity(0.4),
//                   Color.fromRGBO(176, 48, 153, 0.02),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         child,
//       ],
//     );
//   }
// }


// Container(
// // width: 390,
// // height: 844,
// padding: const EdgeInsets.only(bottom: 20),
// clipBehavior: Clip.antiAlias,
// decoration: ShapeDecoration(
// gradient: RadialGradient(
// center: Alignment.bottomLeft,
// radius: 1.24,
// colors: [Color(0xFFFFD6A4), Color(0xFFEDD8E6), Colors.white, Color(0xFFEDD8E6)],
// // stops: [0.1, 0., 0.8, 1.0],
// ),
// shape: RoundedRectangleBorder(
// borderRadius: BorderRadius.circular(22),
// ),
// shadows: [
// BoxShadow(
// color: Color(0x3F000000),
// blurRadius: 4,
// offset: Offset(0, 4),
// spreadRadius: 0,
// )
// ],
// ),
// child: Column(
// mainAxisSize: MainAxisSize.min,
// mainAxisAlignment: MainAxisAlignment.start,
// crossAxisAlignment: CrossAxisAlignment.center,
// children: [
//
// ],
// ),
// );
