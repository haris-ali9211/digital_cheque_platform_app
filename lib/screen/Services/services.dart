import 'package:digital_cheque_platform/screen/Accounts/account.dart';
import 'package:digital_cheque_platform/screen/gradientBackground.dart';
import 'package:digital_cheque_platform/utils/helper.dart';
import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/styles.dart';
import 'Component/widgets.dart';

class Service extends StatefulWidget {
  const Service({super.key});

  @override
  State<Service> createState() => _ServicesState();
}

class _ServicesState extends State<Service> {
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: false,
        appBar: Helper.buildAppBar(
          context,
          null,
          null,
          [
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: Colors.black,
                size: 30.sp, // Responsive Icon Size
              ),
              onPressed: () {
                // Navigator.of(context).pop();
              },
            ),
            Image.asset(
              'assets/icons/meezanBank.png',
              width: 136.w, // Dynamic width
              height: 40.8.h, // Dynamic height
              fit: BoxFit.contain,
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: UtilsColors.white,
                ),
                child: IconButton(
                  icon: Image.asset(
                    'assets/icons/home.png',
                    width: 20.w, // Dynamic width
                    height: 20.h, // Dynamic height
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
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width / 1.4,
                  child: Text(
                    "Mobile Cheque Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 30.sp, // Dynamic font size
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      buildServices(
                          context,
                          "Deposit",
                          "Digitize and Deposit paper cheque as beneficiary",
                          "assets/icons/deposit.png",
                          52.w,
                          56.h,
                              () {
                            Navigator.push(
                              context,
                              Helper.createRoute(const Account()),
                            );
                          }),
                      SizedBox(height: 16.h), // Dynamic height
                      buildServices(
                          context,
                          "Issuance",
                          "Digitize and Issue paper cheque as issuer",
                          "assets/icons/issuance.png",
                          57.w,
                          57.h,
                              () {}),
                      SizedBox(height: 16.h), // Dynamic height
                      buildServices(
                          context,
                          "Accept",
                          "Accept and Deposit digital cheque as beneficiary",
                          "assets/icons/accept.png",
                          43.w,
                          43.h,
                              () {}),
                      SizedBox(height: 16.h), // Dynamic height
                      buildServices(
                          context,
                          "Authenticate",
                          "Review/Validate digitally deposit cheque as issuer",
                          "assets/icons/review.png",
                          50.w,
                          50.h,
                              () {}),
                      SizedBox(height: 16.h), // Dynamic height
                      buildServices(
                          context,
                          "History",
                          "View Mobile Cheque Transaction History",
                          "assets/icons/history.png",
                          50.w,
                          50.h,
                              () {}),
                      SizedBox(
                        height: 45.h, // Dynamic height
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Powered by',
                            style: TextStyle(
                              color: Color(0xFF121212),
                              fontSize: 10.sp, // Dynamic font size
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: 5.w), // Dynamic width
                          Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 0.h),
                                child: Image.asset(
                                  'assets/icons/nift.png',
                                  width: 41.w, // Dynamic width
                                  height: 18.h, // Dynamic height
                                  fit: BoxFit.contain,
                                ),
                              ),
                              SizedBox(height: 8.h), // Dynamic height
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10.h, // Dynamic height
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}