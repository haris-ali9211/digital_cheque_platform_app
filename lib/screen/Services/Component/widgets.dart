import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Accounts/account.dart';

// color: Colors.black.withOpacity(0.1), // Shadow color
// offset: Offset(0, 10), // Position the shadow (0 horizontal, 4 vertical)
// blurRadius: 20.0, // The blur radius of the shadow

Widget buildServices(BuildContext context, String title, String description, String image,
    double imageHeight, double imageWidth) {
  return Material(
    elevation: 3.0,
    borderRadius: BorderRadius.circular(16.0),
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (BuildContext context) => Account()),
        );
      },
      borderRadius: BorderRadius.circular(16.0),
      splashColor: Color.fromRGBO(176, 48, 153, 0.00).withOpacity(0.1), // Add splash color effect
      highlightColor: Color.fromRGBO(255, 214, 164, 0.70).withOpacity(0.1), // Highlight when pressed
      child: Container(
        // decoration: BoxDecoration(
        //   color: Colors.white,
        //   border: Border.all(
        //     color: Colors.grey.withOpacity(0.2),
        //   ),
        //   borderRadius: BorderRadius.circular(16.0),
        //   boxShadow: [
        //     BoxShadow(
        //       color: Colors.black.withOpacity(0.1), // Shadow color
        //       offset: Offset(0, 10),
        //       blurRadius: 20.0,
        //     ),
        //   ],
        // ),
        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Image.asset(
                image,
                width: imageWidth,
                height: imageHeight,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    description,
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF787878),
                    ),
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
