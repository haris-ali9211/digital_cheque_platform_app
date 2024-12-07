import 'package:digital_cheque_platform/screen/ChequeDetails/ChequeDetails.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

import '../../../utils/helper.dart';
import '../../../utils/size_config.dart';
import '../../../utils/styles.dart';
import '../../Deposit/deposit.dart';
import '../../gradientBackground.dart';

class ReviewCheque extends StatefulWidget {
  const ReviewCheque({super.key});

  @override
  State<ReviewCheque> createState() => _ReviewChequeState();
}

class _ReviewChequeState extends State<ReviewCheque> {
  @override
  Widget build(BuildContext context) {

    // DocumentScannerOptions documentOptions = DocumentScannerOptions(
    //   documentFormat: DocumentFormat.jpeg, // set output document format
    //   mode: ScannerMode.base, // to control what features are enabled
    //   pageLimit: 1, // setting a limit to the number of pages scanned
    //   isGalleryImport: false, // importing from the photo gallery
    // );

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height * 0.1,
                      // color: Colors.red,
                      child: Text(
                        "Review Cheque \nFront and Back",
                        style: GoogleFonts.roboto(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          // height: 35 / 30,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Expanded(
                      child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 20.0, horizontal: 20.0),
                          decoration: BoxDecoration(
                            color: UtilsColors.white,
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.4),
                            ),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Container(

                            height: MediaQuery.of(context).size.height,
                            child: Column(
                              children: [
                                Expanded(
                                    child: Stack(
                                      clipBehavior: Clip.none,  // This prevents clipping
                                      children: [
                                        Container(
                                          // width: 320,
                                          height: MediaQuery.of(context).size.height,
                                          decoration: BoxDecoration(
                                            color: UtilsColors.lightGray,
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                        ),
                                        Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height /
                                              4.5,
                                        ),
                                        Positioned(
                                          bottom: -15,
                                          right: 50,
                                          left: 50,
                                          child: Container(
                                            width: 36,
                                            height: 36,
                                            // padding: EdgeInsets.all(1.0),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: UtilsColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  // Shadow color
                                                  offset: Offset(0, 1),
                                                  // Shadow offset (x, y)
                                                  blurRadius: 2,
                                                  // Blur radius (size of the shadow)
                                                  spreadRadius:
                                                      1, // How much the shadow spreads
                                                ),
                                              ],
                                            ),
                                            child: IconButton(
                                              icon: Image.asset(
                                                'assets/icons/expand.png',
                                                width:
                                                    SizeConfig.resizeWidth(3.9),
                                                height: SizeConfig.resizeHeight(
                                                    3.9),
                                                fit: BoxFit.contain,
                                              ),
                                              onPressed: () {
                                                // Navigator.pushAndRemoveUntil(
                                                //   context,
                                                //   Helper.createRoute(const Service()),
                                                //       (route) => false,
                                                // );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    )),
                                SizedBox(
                                  height: 40,
                                ),
                                Expanded(
                                    child: Stack(
                                      clipBehavior: Clip.none,  // This prevents clipping
                                      children: [
                                        Container(
                                          // width: 320,
                                          height: MediaQuery.of(context).size.height,
                                          decoration: BoxDecoration(
                                            color: UtilsColors.lightGray,
                                            borderRadius:
                                            BorderRadius.circular(12.0),
                                          ),
                                        ),
                                        Container(
                                          height: MediaQuery.of(context)
                                              .size
                                              .height /
                                              4.5,
                                        ),
                                        Positioned(
                                          bottom: -15,
                                          right: 50,
                                          left: 50,
                                          child: Container(
                                            width: 36,
                                            height: 36,
                                            // padding: EdgeInsets.all(1.0),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: UtilsColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  // Shadow color
                                                  offset: Offset(0, 1),
                                                  // Shadow offset (x, y)
                                                  blurRadius: 2,
                                                  // Blur radius (size of the shadow)
                                                  spreadRadius:
                                                  1, // How much the shadow spreads
                                                ),
                                              ],
                                            ),
                                            child: IconButton(
                                              icon: Image.asset(
                                                'assets/icons/expand.png',
                                                width:
                                                SizeConfig.resizeWidth(3.9),
                                                height: SizeConfig.resizeHeight(
                                                    3.9),
                                                fit: BoxFit.contain,
                                              ),
                                              onPressed: () {
                                                // Navigator.pushAndRemoveUntil(
                                                //   context,
                                                //   Helper.createRoute(const Service()),
                                                //       (route) => false,
                                                // );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    )),
                                SizedBox(
                                  height: 40,
                                ),
                                SizedBox(
                                  width: 296,
                                  height: 90,
                                  child: Text(
                                    'Keep your cheque ready to scan\nTry to scan in the good lighting for better visibility',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      color: Color(0xFF121212),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 46,
                                  height: 6,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        left: 0,
                                        top: 0,
                                        child: Container(
                                          width: 6,
                                          height: 6,
                                          decoration: ShapeDecoration(
                                            color: Color(0xFFD9D9D9),
                                            shape: OvalBorder(),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 10,
                                        top: 0,
                                        child: Opacity(
                                          opacity: 0.40,
                                          child: Container(
                                            width: 6,
                                            height: 6,
                                            decoration: ShapeDecoration(
                                              color: Color(0xFFD9D9D9),
                                              shape: OvalBorder(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 20,
                                        top: 0,
                                        child: Opacity(
                                          opacity: 0.40,
                                          child: Container(
                                            width: 6,
                                            height: 6,
                                            decoration: ShapeDecoration(
                                              color: Color(0xFFD9D9D9),
                                              shape: OvalBorder(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 30,
                                        top: 0,
                                        child: Opacity(
                                          opacity: 0.40,
                                          child: Container(
                                            width: 6,
                                            height: 6,
                                            decoration: ShapeDecoration(
                                              color: Color(0xFFD9D9D9),
                                              shape: OvalBorder(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 40,
                                        top: 0,
                                        child: Opacity(
                                          opacity: 0.40,
                                          child: Container(
                                            width: 6,
                                            height: 6,
                                            decoration: ShapeDecoration(
                                              color: Color(0xFFD9D9D9),
                                              shape: OvalBorder(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    )
                  ],
                ),
              )),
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
                size: 30,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            Image.asset(
              'assets/icons/meezanBank.png',
              width: 136, //SizeConfig.resizeWidth(40),
              height: 40.8, //SizeConfig.resizeHeight(40),
              fit: BoxFit.contain,
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: UtilsColors.white,
                ),
                child: IconButton(
                  icon: Image.asset(
                    'assets/icons/home.png',
                    width: 20, //SizeConfig.resizeWidth(5),
                    height: 20, //SizeConfig.resizeHeight(5),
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
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
            child: ElevatedButton(
              onPressed: () async {
                // final scanner = DocumentScanner(
                //   options: documentOptions,
                // );
                //
                // final result = await scanner.scanDocument();
                //
                // if (result != null) {
                //   print("Result: ${result.images}");
                // }else{
                //   print("Result: null");
                // }
                // scanner.close();

                Navigator.push(context, Helper.createRoute(const ChequeDetails()));
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: UtilsColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Continue",
                style: GoogleFonts.roboto(
                  fontSize: 16,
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
