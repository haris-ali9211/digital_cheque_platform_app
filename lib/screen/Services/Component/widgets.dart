import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:digital_cheque_platform/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Accounts/account.dart';


Widget buildServices(BuildContext context, String title, String description, String image,
    double imageHeight, double imageWidth, Function onTab) {
  return Container(
    // width: double.infinity,
    height: SizeConfig.resizeWidth(25),
    decoration: BoxDecoration(
      color: Colors.white,
      // border: Border.all(
      //   color: Colors.grey.withOpacity(0.2),
      // ),
      borderRadius: BorderRadius.circular(16.0),
      // boxShadow: [
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.1), // Shadow color
      //     offset: Offset(0, 10),
      //     blurRadius: 20.0,
      //   ),
      // ],
    ),
    // padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
    child: ElevatedButton(
      onPressed: () {
       onTab();
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
        backgroundColor: Colors.white,
        elevation: 5, // No shadow effect from the ElevatedButton
        overlayColor:Color.fromRGBO(255, 214, 164, 0.70).withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: BorderSide(
            color: Colors.grey.withOpacity(0.2),
            width: 1.0,
          ),
        ),
        shadowColor: Colors.black.withOpacity(0.5),
      ),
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: SizeConfig.resizeFont(14),
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: SizeConfig.resizeHeight(1.22),
                ),
                Text(
                  description,
                  style: GoogleFonts.roboto(
                    fontSize: SizeConfig.resizeFont(10),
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
  );
}
