import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/styles.dart';

Widget buildAccountsRow(
    BuildContext context,
    int index,
    String name,
    String number,
    String branch,
    Function onTab
    ) {
  return Container(
    // height: 110.h, // Dynamic height
    // padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
    // Dynamic padding
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r), // Dynamic border radius
      boxShadow: [
        BoxShadow(
          color: UtilsBorder.PrimaryShadow,
          blurRadius: 8.r, // Dynamic blur radius
          offset: Offset(0, 9.h), // Dynamic offset
        ),
        BoxShadow(
          color: UtilsBorder.PrimaryShadow,
          blurRadius: 3.r, // Dynamic blur radius
          offset: Offset(0, 2.h), // Dynamic offset
        ),
      ],
    ),
    child: ElevatedButton(
        onPressed: () => onTab(),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r), // Dynamic border radius
          ),
          overlayColor: UtilsColors.primary,
          elevation: 0,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.roboto(
                      color: Color(0xFF121212),
                      fontSize: 18.sp, // Dynamic font size
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h), // Dynamic height
                  Text(
                    number,
                    style: GoogleFonts.inter(
                      color: Color(0xFF777777),
                      fontSize: 16.sp, // Dynamic font size
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 2.h), // Dynamic height
                  Text(
                    branch,
                    style: GoogleFonts.inter(
                      color: Color(0xFF777777),
                      fontSize: 16.sp, // Dynamic font size
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        )),
  );
}
