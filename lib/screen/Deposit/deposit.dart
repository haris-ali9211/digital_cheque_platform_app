import 'package:digital_cheque_platform/bloc/process_cheque/_bloc.dart';
import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:digital_cheque_platform/utils/static_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rive/rive.dart' as Rive;
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/helper.dart';
import '../../utils/styles.dart';
import '../Accounts/Component/widgets.dart';
import '../Transactions/transaction.dart';
import '../gradientBackground.dart';

class Deposit extends StatefulWidget {
  const Deposit(
      {super.key,
      this.extractedAmount,
      this.extractedMicr,
      this.extractedDate,
      this.extractedPayeeName});
  final String? extractedDate;
  final String? extractedAmount;
  final String? extractedMicr;
  final String? extractedPayeeName;

  @override
  State<Deposit> createState() => _DepositState();
}

Widget riveSuccessAnimation(BuildContext context) {
  return Container(
    height: 200,
    // color: Colors.white,
    child: Rive.RiveAnimation.asset(
      'assets/animation/succes.riv',
    ),
  );
}

class _DepositState extends State<Deposit> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {

    final accountIndex =
        context.read<ProcessChequeBloc>().state.processChequeStateModel.selectedAccount;

    final chequeData = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .chequeDetailsParseWithGPT;

    final micrCode = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .extractedMicrCode?.replaceAll(' ', '');

    print("micrCode: $micrCode");


    String modifiedMicrCode = 'C$micrCode' + 'B';
    // if (micrCode != "" && micrCode != null) {
    //
    //   micrCode?.replaceAll(' ', '');
    //   // Add "A" at the beginning and "C" at the end
    //   modifiedMicrCode = 'C$micrCode' + 'B';
    //
    //   // Add "a" after the 8th character
    //   modifiedMicrCode = modifiedMicrCode.substring(0, 9) +
    //       'C' +
    //
    //       modifiedMicrCode.substring(8);
    //
    //   // Add "b" after the 15th character
    //   modifiedMicrCode = modifiedMicrCode.substring(0, 16) +
    //       'A' +
    //       modifiedMicrCode.substring(15);
    //
    //   // Add "a" after the 31st character
    //   modifiedMicrCode = modifiedMicrCode.substring(0, 32) +
    //       'C' +
    //       modifiedMicrCode.substring(31);
    // }

    return GradientBackground(
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: Helper.buildAppBar(
              context,
              null,
              null,
              [
                IconButton(
                  icon: Icon(
                    Icons.chevron_left,
                    color: Colors.black,
                    size: 30.sp,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                Image.asset(
                  'assets/icons/meezanBank.png',
                  width: 136.w,
                  height: 40.8.h,
                  fit: BoxFit.contain,
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: UtilsColors.white,
                    ),
                    child: IconButton(
                      icon: Image.asset(
                        'assets/icons/home.png',
                        width: 20.w,
                        height: 20.h,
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
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 20.0.h, top: 10.0.h),
                    child: SizedBox(
                      child: Text(
                        "Select your Account \nto Deposit",
                        style: GoogleFonts.roboto(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w700,
                          height: 35.h / 30.sp,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                            enabled: modifiedMicrCode == "" ,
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
                                    child: Text(modifiedMicrCode ?? 'N/A',
                                        style: TextStyle(
                                          fontFamily: 'micr-enc',
                                          fontSize: 14.sp,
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
                          SizedBox( height: 20.h,),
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
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 30.0.h),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    isLoading = true;
                  });
                  Future.delayed(const Duration(seconds: 3), () {
                    setState(() {
                      isLoading = false;
                    });
                    Future.delayed(const Duration(milliseconds: 500), () {
                      Navigator.push(
                        context,
                        Helper.createRoute( Transaction(
                          extractedAmount: widget.extractedAmount,
                          extractedMicr: modifiedMicrCode,
                          extractedDate: widget.extractedDate,
                        )),
                      );
                    });
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  backgroundColor: UtilsColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  "Deposit",
                  style: GoogleFonts.roboto(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: UtilsColors.SecondaryText,
                  ),
                ),
              ),
            ),
          ),
          if (isLoading)
            AnimatedOpacity(
              duration: const Duration(seconds: 10),
              opacity: 0.5,
              child: Container(
                color: Colors.white,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          if (isLoading)
            Positioned(
              child: Center(
                child: riveSuccessAnimation(context),
              ),
            ),
        ],
      ),
    );
  }
}
