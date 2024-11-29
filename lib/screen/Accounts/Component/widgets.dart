import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/styles.dart';

Widget buildAccountsRow(int index, String name, String number, String branch,
    int selectedIndex, Function(int) onTap,) {
  final isSelected = selectedIndex == index;

  return GestureDetector(
    onTap: () {
      onTap(index);
    },
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 19.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: isSelected ? UtilsColors.primary : Colors.white,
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
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            Text(
              number,
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: isSelected ? Colors.white : Colors.black,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            Text(
              branch,
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: isSelected ? Colors.white : Colors.black,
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