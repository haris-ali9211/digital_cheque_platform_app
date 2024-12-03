import 'package:flutter/material.dart';

class Helper {

  static buildAppBar(BuildContext context, String? title,
      Widget? leadingWidget, List<Widget>? actions) {
    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      leading: leadingWidget ?? Container(),
      title: title != null
          ? Text(
              title,
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.normal,
                  fontSize: 19.0),
            )
          : null,
      actions: actions ?? [],
    );
  }

  static Route createRoute(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Start from the left (off-screen) and end at the center (on-screen)
        const begin = Offset(1.0, 0.0);  // Slide from the left
        const end = Offset.zero;          // End at the original position
        const curve = Curves.easeInOut;   // Smooth animation curve

        // Create a Tween to animate the offset
        final tween = Tween(begin: begin, end: end);

        // Apply the curve to the animation
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: curve,
        );

        // Return a SlideTransition with the tweened animation
        return SlideTransition(
          position: tween.animate(curvedAnimation),
          child: child,
        );
      },
    );
  }

}
