import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';


Widget buildServices(BuildContext context, String title, String description,
    String image, double imageWidth, double imageHeight, Function onTap) {
  return GestureDetector(
    onTap: () => onTap(),
    child: Container(
      // width: 350.w,
      // height: 98.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16.r), // Dynamic border radius
        boxShadow: [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 8.r, // Dynamic blur radius
            offset: Offset(0, 9.h), // Dynamic shadow offset
          ),
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 3.r, // Dynamic blur radius
            offset: Offset(0, 2.h), // Dynamic shadow offset
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52.w,
            height: 56.h,
            // width: imageWidth.w, // Dynamic width
            // height: imageHeight.h, // Dynamic height
            child: Image.asset(
              image,
              // width: imageWidth.w, // Dynamic width
              // height: imageHeight.h, // Dynamic height
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 24.w), // Dynamic width
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    color: Color(0xFF121212),
                    fontSize: 18.sp, // Dynamic font size
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h), // Dynamic height
                Text(
                  description,
                  style: GoogleFonts.roboto(
                    color: Color(0xFF777777),
                    fontSize: 12.sp, // Dynamic font size
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}