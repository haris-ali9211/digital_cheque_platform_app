import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../bloc/process_cheque/_bloc.dart';
import '../../utils/helper.dart';
import '../../utils/static_data.dart';
import '../../utils/styles.dart';
import '../Accounts/Component/widgets.dart';
import '../gradientBackground.dart';

class SnapShot extends StatefulWidget {
  const SnapShot(
      {super.key,
      this.extractedMicr,
      this.extractedAmount,
      this.extractedDate});

  final String? extractedAmount;
  final String? extractedMicr;
  final String? extractedDate;

  @override
  State<SnapShot> createState() => _SnapShotState();
}

class _SnapShotState extends State<SnapShot> {
  ScreenshotController screenshotController = ScreenshotController();

  Future<void> captureScreenshot() async {
    try {
      // Capture the screenshot with a short delay
      final image = await screenshotController.capture(
          delay: const Duration(milliseconds: 10));

      if (image != null) {
        // Get the directory to save the image
        final directory = await getApplicationDocumentsDirectory();

        var uuidString = await Helper.generateUniqueId();

        // Create a new file to save the screenshot
        final imagePath = File('${directory.path}/$uuidString.png');

        // Write the image bytes to the file
        await imagePath.writeAsBytes(image);

        // Convert the file path to XFile and share it
        await Share.shareXFiles([XFile(imagePath.path)]);

        // // Now initiate file download using flutter_file_downloader
        // String downloadLink = imagePath
        //     .path; // This can be your file URL or local path.
        // String code = uuidString; // You can use a specific code to name your file
        // String exportType = 'png'; // Adjust based on your file type (png, jpg, etc.)
        //
        // // Download the file using FileDownloader
        // FileDownloader.downloadFile(
        //   url: downloadLink,
        //   name: "$code.$exportType",
        //   onDownloadCompleted: (String path) {
        //     print('FILE DOWNLOADED TO PATH: $path');
        //   },
        //   onDownloadError: (String error) {
        //     print('DOWNLOAD ERROR: $error');
        //     throw Exception('Error: $error');
        //   },
        // );
      }
    } catch (e) {
      print("Error capturing screenshot: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final accountIndex = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .selectedAccount;

    final chequeData = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .chequeDetailsParseWithGPT;

    return Screenshot(
      controller: screenshotController,
      child: GradientBackground(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: Helper.buildAppBar(
          context,
          Image.asset(
            'assets/icons/meezanBank.png',
            width: 136.w,
            height: 40.8.h,
            fit: BoxFit.contain,
          ),
          null,
          [
            GestureDetector(
              onTap: captureScreenshot,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                child: Text("Share", style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.black)),
              ),
            )
          ],
        ),
        body: Padding(
          padding:
              const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 5),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 16.h,
                    ),
                    decoration: ShapeDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 12.h),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 17.h,
                                  width: 17.w,
                                  decoration: ShapeDecoration(
                                    color: Colors.green,
                                    shape: OvalBorder(
                                      side: BorderSide(
                                          width: 2.w, color: Colors.green),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 12.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  'Cheque Desposited',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF121212),
                                    fontSize: 12.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  height: 17.h,
                                  width: 17.w,
                                  decoration: ShapeDecoration(
                                    // color: Colors.green,
                                    shape: OvalBorder(
                                      side: BorderSide(
                                          width: 2.w,
                                          color: Colors.transparent),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.transparent,
                                    size: 12.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  'Reference: D202501140158406221',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF121212),
                                    fontSize: 12.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  height: 17.h,
                                  width: 17.w,
                                  decoration: ShapeDecoration(
                                    // color: Colors.green,
                                    shape: OvalBorder(
                                      side: BorderSide(
                                          width: 2.w,
                                          color: Colors.transparent),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.transparent,
                                    size: 12.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  '25 12 2024 . 12:02 PM',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF121212),
                                    fontSize: 12.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          left: 20.w,
                          right: 20.w,
                          top: 18.h,
                        ),
                        decoration: ShapeDecoration(
                          color: UtilsColors.BAF,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.r),
                              topRight: Radius.circular(16.r),
                            ),
                          ),
                          shadows: [
                            BoxShadow(
                              color: Color(0x07000000),
                              blurRadius: 8.r,
                              offset: Offset(0, 9.h),
                            ),
                            BoxShadow(
                              color: Color(0x07000000),
                              blurRadius: 3.r,
                              offset: Offset(0, 2.h),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset(
                                  'assets/icons/BAF.png',
                                  width: 125.w,
                                  height: 60.h,
                                  fit: BoxFit.contain,
                                ),
                                Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 13.w, vertical: 4.h),
                                      decoration: ShapeDecoration(
                                        color: Color(0xFFF5F5F5),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(80.r),
                                        ),
                                      ),
                                      child: Text(
                                        chequeData?.chequeNumber ?? 'N/A',
                                        style: GoogleFonts.inter(
                                          color: Color(0xFF121212),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      widget.extractedDate ?? 'N/A',
                                      style: GoogleFonts.inter(
                                        color: Color(0xFF121212),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        "",
                                        style: TextStyle(
                                          fontSize: 5.sp,
                                        ),
                                      ),
                                      Text(
                                        "PKR",
                                        style: GoogleFonts.inter(
                                          color: Color(0xFF333333),
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    widget.extractedAmount ?? 'N/A',
                                    style: GoogleFonts.inter(
                                      color: Color(0xFF333333),
                                      fontSize: 48.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chequeData?.payeeName ?? 'N/A',
                                  style: GoogleFonts.roboto(
                                    color: Color(0xFF121212),
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  chequeData?.ibanNumber ?? 'N/A',
                                  style: GoogleFonts.inter(
                                    color: Color(0xFF777777),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  chequeData?.bankName ?? 'N/A',
                                  style: GoogleFonts.inter(
                                    color: Color(0xFF777777),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(
                                  height: 5.h,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Skeletonizer(
                        enabled: widget.extractedMicr == "",
                        child: Container(
                          padding: EdgeInsets.only(
                              top: 8.w, left: 20.w, right: 20.w, bottom: 10.w),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(16.r),
                                bottomLeft: Radius.circular(16.r),
                              ),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x07000000),
                                blurRadius: 8.r,
                                offset: Offset(0, 9.h),
                              ),
                              BoxShadow(
                                color: Color(0x07000000),
                                blurRadius: 3.r,
                                offset: Offset(0, 2.h),
                              )
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: Text(widget.extractedMicr ?? 'N/A',
                                    style: TextStyle(
                                      fontFamily: 'micr-enc',
                                      fontSize: 19.sp,
                                      fontWeight: FontWeight.w600,
                                      color: UtilsColors.gray2,
                                    )),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Image.asset(
                        "assets/icons/south.png",
                        width: 15.w,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      buildAccountsRow(
                        context,
                        0,
                        StaticData.accounts[accountIndex]?['name'] ?? "",
                        StaticData.accounts[accountIndex]?['number'] ?? "",
                        StaticData.accounts[accountIndex]?['branch'] ?? "",
                        () {},
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Powered by',
                        style: TextStyle(
                          color: Color(0xFF121212),
                          fontSize: 10.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 0.h),
                            child: Image.asset(
                              'assets/icons/nift.png',
                              width: 41.w,
                              height: 18.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                          SizedBox(height: 8.h),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}
