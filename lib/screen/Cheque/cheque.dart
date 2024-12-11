import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

// import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

import '../../utils/helper.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';
import 'SubScreen/reviewCheque.dart';

class Cheque extends StatefulWidget {
  const Cheque({super.key});

  @override
  State<Cheque> createState() => _ChequeState();
}

class _ChequeState extends State<Cheque> {
  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtil

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w, // Adapted padding
            ),
            child: SizedBox(
              height: 1.sh, // Full screen height
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Capture Cheque \nFront Side",
                    style: GoogleFonts.roboto(
                      fontSize: 30.sp, // Adapted font size
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(
                    height: 20.h, // Adapted height
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 20.h, // Adapted vertical padding
                        horizontal: 20.w, // Adapted horizontal padding
                      ),
                      decoration: BoxDecoration(
                        color: UtilsColors.white,
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                        borderRadius: BorderRadius.circular(18.r), // Adapted border radius
                      ),
                      child: Container(
                        height: 1.sh, // Full screen height
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(20.w), // Adapted padding
                                decoration: BoxDecoration(
                                  color: UtilsColors.lightGray,
                                  borderRadius: BorderRadius.circular(12.r), // Adapted border radius
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 20.h, // Adapted height
                            ),
                            SizedBox(
                              width: 296.w, // Adapted width
                              height: 90.h, // Adapted height
                              child: Text(
                                'Keep your cheque ready to scan\nTry to scan in good lighting for better visibility',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  color: Color(0xFF121212),
                                  fontSize: 14.sp, // Adapted font size
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Container(
                              width: 46.w, // Adapted width
                              height: 6.h, // Adapted height
                              child: Stack(
                                children: List.generate(5, (index) {
                                  return Positioned(
                                    left: 10.w * index, // Adapted position
                                    top: 0,
                                    child: Opacity(
                                      opacity: index == 0 ? 1 : 0.4,
                                      child: Container(
                                        width: 6.w, // Adapted width
                                        height: 6.h, // Adapted height
                                        decoration: ShapeDecoration(
                                          color: Color(0xFFD9D9D9),
                                          shape: OvalBorder(),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        appBar: Helper.buildAppBar(
          context,
          null,
          null,
          [
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: Colors.black,
                size: 30.sp, // Adapted icon size
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            Image.asset(
              'assets/icons/meezanBank.png',
              width: 136.w, // Adapted width
              height: 40.8.h, // Adapted height
              fit: BoxFit.contain,
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w), // Adapted padding
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: UtilsColors.white,
                ),
                child: IconButton(
                  icon: Image.asset(
                    'assets/icons/home.png',
                    width: 20.w, // Adapted width
                    height: 20.h, // Adapted height
                    fit: BoxFit.contain,
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      Helper.createRoute(const Service()),
                          (route) => false,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w, // Adapted horizontal padding
              vertical: 30.h, // Adapted vertical padding
            ),
            child: ElevatedButton(
              onPressed: () async {
                Navigator.push(
                  context,
                  Helper.createRoute(const ReviewCheque()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  vertical: 16.h, // Adapted vertical padding
                ),
                backgroundColor: UtilsColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r), // Adapted border radius
                ),
              ),
              child: Text(
                "Continue",
                style: GoogleFonts.roboto(
                  fontSize: 16.sp, // Adapted font size
                  fontWeight: FontWeight.w600,
                  color: UtilsColors.SecondaryText,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}