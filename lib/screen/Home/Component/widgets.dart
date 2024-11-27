import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


Widget buildServices(String title, String description, String image,
    double imageHeight, double imageWidth) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.grey,
      ),
      borderRadius: BorderRadius.circular(16.0),
    ),
    child: Row(
      children: [
        Expanded(
          flex: 1, // 1/4 of the total width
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
          flex: 3, // 3/4 of the total width
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  decorationColor: Colors.black,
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
  );
}