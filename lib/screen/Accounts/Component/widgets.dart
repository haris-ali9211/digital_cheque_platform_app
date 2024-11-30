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
  ) {

  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (BuildContext context) => Cheque()),
      );
    },
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 19.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // Shadow color
              offset: Offset(0, 10),
              blurRadius: 20.0,
            ),
          ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: GoogleFonts.roboto(
                fontSize: SizeConfig.resizeFont(14),
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            Text(
              number,
              style: GoogleFonts.roboto(
                fontSize: SizeConfig.resizeFont(12),
                fontWeight: FontWeight.w400,
                color: UtilsColors.gray2,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            Text(
              branch,
              style: GoogleFonts.roboto(
                fontSize: SizeConfig.resizeFont(12),
                fontWeight: FontWeight.w400,
                color: UtilsColors.gray2,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    ),
  );
}