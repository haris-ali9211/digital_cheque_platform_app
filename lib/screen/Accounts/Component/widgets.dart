import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/size_config.dart';
import '../../../utils/styles.dart';
import '../../Cheque/cheque.dart';

Widget buildAccountsRow(
  BuildContext context,
  int index,
  String name,
  String number,
  String branch,
    Function onTab
  ) {

  return GestureDetector(
    onTap: () {
     onTab();
    },
    child:Container(
      // width: 350,
      height: 110,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: ShapeDecoration(
        color: Colors.white,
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
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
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
                      number,
                      style: GoogleFonts.inter(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        // height: 0.09,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      branch,
                      style: GoogleFonts.inter(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        // height: 0.09,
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