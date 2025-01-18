import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/styles.dart';

Widget buildServices(BuildContext context, String title, String description,
    String image, double imageWidth, double imageHeight, Function onTap) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.8),
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: [
        BoxShadow(
          color: UtilsBorder.PrimaryShadow,
          blurRadius: 8.r,
          offset: Offset(0, 9.h),
        ),
        BoxShadow(
          color: UtilsBorder.PrimaryShadow,
          blurRadius: 3.r,
          offset: Offset(0, 2.h),
        ),
      ],
    ),
    child: ElevatedButton(
      onPressed: () => onTap(),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h), backgroundColor: Colors.white.withOpacity(0.8), // Button background color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r), // Dynamic border radius
        ),
        overlayColor: UtilsColors.primary,
        elevation: 0,
      ),
      child: Container(
        padding: EdgeInsets.all(0),
        child: Row(
          children: [
            Container(
              width: 52.w,
              height: 56.h,
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: 24.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.roboto(
                      color: Color(0xFF121212),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    description,
                    style: GoogleFonts.roboto(
                      color: Color(0xFF777777),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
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
