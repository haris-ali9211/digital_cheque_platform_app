import 'package:digital_cheque_platform/screen/SnapShot/snapShot.dart';
import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../bloc/process_cheque/_bloc.dart';
import '../../utils/helper.dart';
import '../../utils/static_data.dart';
import '../../utils/styles.dart';
import '../Accounts/Component/widgets.dart';
import '../gradientBackground.dart';

class Transaction extends StatefulWidget {
  const Transaction({super.key, this.extractedMicr, this.extractedAmount, this.extractedDate});

  final String? extractedAmount;
  final String? extractedMicr;
  final String? extractedDate;

  @override
  State<Transaction> createState() => _TransactionState();
}

class _TransactionState extends State<Transaction> {
  @override
  Widget build(BuildContext context) {

    final accountIndex =
        context.read<ProcessChequeBloc>().state.processChequeStateModel.selectedAccount;

    final chequeData = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .chequeDetailsParseWithGPT;

    return GradientBackground(
      child: Scaffold(
          backgroundColor: Colors.transparent,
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
                          Text(
                            'Transaction Successful',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.roboto(
                              color: Color(0xFF121212),
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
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
                                    child: VerticalDivider(
                                      thickness: 2.w,
                                      color: Colors.green,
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
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 8.5.h,
                                          width: 8.5.w,
                                          child: VerticalDivider(
                                            thickness: 2.w,
                                            color: Colors.green,
                                          ),
                                        ),
                                        Container(
                                          height: 8.5.h,
                                          width: 8.5.w,
                                          child: VerticalDivider(
                                            thickness: 2.w,
                                            color: Colors.yellow,
                                          ),
                                        ),
                                      ],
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
                              SizedBox(
                                height: 12.h,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 17.h,
                                      width: 17.w,
                                      child: VerticalDivider(
                                        thickness: 2.w,
                                        color: Colors.yellow,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 17.h,
                                    width: 17.w,
                                    padding: EdgeInsets.all(8.w),
                                    decoration: ShapeDecoration(
                                      color: Colors.white,
                                      shape: OvalBorder(
                                        side: BorderSide(
                                            width: 2.w, color: Colors.yellow),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Text(
                                    'Waiting for Approval',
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                top: 8.w,
                                left: 20.w,
                                right: 20.w,
                                bottom: 10.w),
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
                    SizedBox(
                      height: 16.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              Helper.createRoute(
                                  SnapShot(
                                extractedAmount: widget.extractedAmount,
                                extractedMicr: widget.extractedMicr,
                                extractedDate: widget.extractedDate,
                              )),
                            );
                          },
                          child: Container(
                            width: 42.w,
                            height: 44.h,
                            padding: const EdgeInsets.all(12),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(180.r),
                              ),
                              shadows: [
                                BoxShadow(
                                  color: Color(0x0F000000),
                                  blurRadius: 2,
                                  offset: Offset(0, 3),
                                  spreadRadius: 0,
                                )
                              ],
                            ),
                            child: Image.asset(
                              width: 18.w,
                              height: 18.h,
                              "assets/icons/share.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Container(
                          width: 42.w,
                          height: 44.h,
                          padding: const EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(80.r),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x0F000000),
                                blurRadius: 2,
                                offset: Offset(0, 3),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Image.asset(
                            width: 18.w,
                            height: 18.h,
                            "assets/icons/download.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 45.h),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     Text(
                    //       'Powered by',
                    //       style: TextStyle(
                    //         color: Color(0xFF121212),
                    //         fontSize: 10.sp,
                    //         fontFamily: 'Inter',
                    //         fontWeight: FontWeight.w400,
                    //       ),
                    //     ),
                    //     SizedBox(width: 5.w),
                    //     Column(
                    //       children: [
                    //         Padding(
                    //           padding: EdgeInsets.only(bottom: 0.h),
                    //           child: Image.asset(
                    //             'assets/icons/nift.png',
                    //             width: 41.w,
                    //             height: 18.h,
                    //             fit: BoxFit.contain,
                    //           ),
                    //         ),
                    //         SizedBox(height: 8.h),
                    //       ],
                    //     )
                    //   ],
                    // ),
                    // SizedBox(height: 5.h),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
