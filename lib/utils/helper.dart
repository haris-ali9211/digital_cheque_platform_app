import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:uuid/uuid.dart';

class Helper {

  static buildAppBar(BuildContext context, Widget? title,
      Widget? leadingWidget, List<Widget>? actions) {
    return AppBar(
      // systemOverlayStyle: SystemUiOverlayStyle(
      //   // systemNavigationBarColor: Colors.transparent, // Navigation bar
      //   statusBarColor: Colors.transparent, // Status bar
      // ),
      centerTitle: false,
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      leading: leadingWidget ?? Container(),
      title: title != null
          ? title
          : null,
      actions: actions ?? [],
    );
  }

  static void showToast({
    required BuildContext? context,
    required String message,
    String? description,
    IconData? icon = Icons.check,
    Color? primaryColor,
    Duration autoCloseDuration = const Duration(seconds: 5),
  }) {
    toastification.show(
      title: Text(message),
      description: description != null ? Text(description) : null,
      autoCloseDuration: autoCloseDuration,
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      alignment: Alignment.topCenter,
      direction: TextDirection.ltr,
      icon: Icon(icon),
      showIcon: true, // show or hide the icon
      primaryColor: primaryColor,
    );
  }

  static generateUniqueId() {
    const uuid = Uuid();
    String uuidString = uuid.v4();
    return uuidString;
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

  static Future<String?> uploadImageToFirebase(File imageFile, String fileName) async {
    try {
      final storageRef = FirebaseStorage.instance.ref().child('cheques/$fileName');
      await storageRef.putFile(imageFile);
      String downloadUrl = await storageRef.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print("Error uploading image: $e");
      return null;
    }
  }


  static String? extractNumberFromText(String? extractedText) {
    if (extractedText == null || extractedText.isEmpty) {
      print("No text found");
      return "";
    }

    // Regular expression to match numbers (with optional commas and decimals)
    final RegExp numberRegex = RegExp(r'\d{1,3}(?:,\d{3})*(?:\.\d+)?');

    // Find the first match in the text
    final match = numberRegex.firstMatch(extractedText);

    if (match != null) {
      print("Extracted number: ${match.group(0)}");
      return match.group(0);
    } else {
      print("No number found");
      return "";
    }
  }

}
