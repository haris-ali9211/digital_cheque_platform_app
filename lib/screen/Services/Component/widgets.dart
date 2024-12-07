import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


Widget buildServices(BuildContext context, String title, String description,
    String image, double imageWidth, double imageHeight, Function onTab) {
  return InkWell(
    onTap: (){
      onTab();
    },
    child: Container(
      // width: 350,
      height: 98,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: ShapeDecoration(
        color: Colors.white.withOpacity(0.800000011920929),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 8,
            offset: Offset(0, 9),
            spreadRadius: 0,
          ),BoxShadow(
            color: Color(0x07000000),
            blurRadius: 3,
            offset: Offset(0, 2),
            spreadRadius: 0,
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 56,
            child: Image.asset(
              image,
              width: imageWidth,
              height: imageHeight,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.roboto(
                      color: Color(0xFF121212),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      // height: 0.08,
                    ),
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      description,
                      style: GoogleFonts.roboto(
                        color: Color(0xFF777777),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        // height: 0.11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    )
  );

}
