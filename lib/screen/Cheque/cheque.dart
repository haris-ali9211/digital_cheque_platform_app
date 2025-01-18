import 'dart:io';

import 'package:digital_cheque_platform/bloc/process_cheque/_bloc.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

import '../../utils/helper.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';
import 'SubScreen/reviewCheque.dart';

class Cheque extends StatefulWidget {
  const Cheque({super.key});

  @override
  State<Cheque> createState() => _ChequeState();
}

DocumentScannerOptions documentOptions = DocumentScannerOptions(
  documentFormat: DocumentFormat.jpeg, // set output document format
  mode: ScannerMode.base, // to control what features are enabled
  pageLimit: 1, // setting a limit to the number of pages scanned
  isGalleryImport: false, // importing from the photo gallery
);

class _ChequeState extends State<Cheque> {
  Map<String, dynamic> chequeImages = {};



  Future<void> captureFirstImage() async {
    try {
      final scanner = DocumentScanner(options: documentOptions);

      final frontImage = await scanner.scanDocument();
      if (frontImage.images.isNotEmpty) {
        File? frontImageFile = frontImage.images.first.isNotEmpty
            ? File(frontImage.images.first)
            : null;

        // final uuidString = Helper.generateUniqueId();
        //
        // String uniqueFileName = "$uuidString.${DateTime.now()}";
        // var imageUrl =
        //     await Helper.uploadImageToFirebase(frontImageFile!, uniqueFileName);
        //
        // context
        //     .read<ProcessChequeBloc>()
        //     .add(ExtractedMicrCode(imageUrl ?? ""));

        context
            .read<ProcessChequeBloc>()
            .add(ProcessCheque(file: frontImageFile));

        setState(() {
          chequeImages = {
            'front': frontImage.images.first,
          };
        });
        Helper.showToast(
          context: null,
          message: 'Front Side Cheque Captured',
          icon: Icons.check_circle,
        );
      } else {
        Helper.showToast(
          context: null,
          message: 'Failed to capture cheque image',
          icon: Icons.error,
          primaryColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error in document scanner: $e");
      Helper.showToast(
        context: context,
        message: 'An error occurred during scanning',
        icon: Icons.error,
        primaryColor: Colors.red,
      );
    }
  }

  // Function to handle the second image capture
  Future<void> captureSecondImage() async {
    try {
      final scanner = DocumentScanner(options: documentOptions);

      final backImage = await scanner.scanDocument();
      if (backImage?.images.isNotEmpty ?? false) {
        setState(() {
          chequeImages = {
            ...chequeImages,
            'back': backImage.images.first,
          };
        });
        Helper.showToast(
          context: null,
          message: 'Back Side Cheque Captured',
          icon: Icons.check_circle,
        );
        Navigator.push(
          context,
          Helper.createRoute(ReviewCheque(
            chequeDetails: chequeImages,
          )),
        );
      } else {
        Helper.showToast(
          context: null,
          message: 'Failed to capture image',
          icon: Icons.error,
          primaryColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error in document scanner: $e");
      Helper.showToast(
        context: null,
        message: 'An error occurred during scanning',
        icon: Icons.error,
        primaryColor: Colors.red,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
            ),
            child: SizedBox(
              height: 1.sh, // Full screen height
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Capture Cheque \n${chequeImages.length == 0 ? "Front" : "Back"} Side",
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
                        borderRadius: BorderRadius.circular(
                            18.r), // Adapted border radius
                      ),
                      child: Container(
                        height: 1.sh, // Full screen height
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(20.w),
                                // Adapted padding
                                decoration: BoxDecoration(
                                  color: UtilsColors.lightGray,
                                  borderRadius: BorderRadius.circular(
                                      12.r), // Adapted border radius
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 20.h, // Adapted height
                            ),
                            SizedBox(
                              width: 296.w,
                              height: 90.h,
                              child: Text(
                                  'Keep your cheque ready to scan\nTry to scan in the good lighting for better visibility',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  )),
                            ),
                            SizedBox(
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
        appBar: AppBar(
          leading: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Icon(
                    Icons.chevron_left,
                    color: Colors.black,
                    size: 24.sp,
                  ),
                ),
                Image.asset(
                  'assets/icons/meezanBank.png',
                  width: 136.w,
                ),
              ],
            ),
          ),
          title: SizedBox.shrink(),
          actions: [
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                    // backgroundColor:                   UtilsColors.primary,
                    overlayColor: UtilsColors.primary),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    Helper.createRoute(const Service()),
                        (route) => false,
                  );
                },
                child: Image.asset(
                  'assets/icons/home.png',
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.contain,
                )),
          ],
        ),
        bottomNavigationBar: Container(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 15.h,
            ),
            child: ElevatedButton(
              onPressed: () async {
                if (Platform.isIOS) {
                  Helper.showToast(
                      icon: Icons.error,
                      primaryColor: Colors.red,
                      context: context,
                      message: "This feature is not available on IOS");
                } else {
                  if (chequeImages['front'] == null) {
                    captureFirstImage();
                  } else if (chequeImages['back'] == null) {
                    captureSecondImage();
                  } else if (chequeImages['front'] != null &&
                      chequeImages['back'] != null) {
                    Navigator.push(
                      context,
                      Helper.createRoute(ReviewCheque(
                        chequeDetails: chequeImages,
                      )),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  vertical: 16.h, // Adapted vertical padding
                ),
                backgroundColor: UtilsColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12.r), // Adapted border radius
                ),
              ),
              child: Text('Continue',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: UtilsColors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
