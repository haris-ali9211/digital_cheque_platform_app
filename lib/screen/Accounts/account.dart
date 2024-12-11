import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../Cheque/cheque.dart';
import '../gradientBackground.dart';
import 'Component/widgets.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  int? selectedAccountIndex;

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
                size: 30.sp, // Responsive icon size
              ),
              onPressed: () {
                Navigator.of(context).pop();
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
                padding: EdgeInsets.only(bottom: 20.h, top: 11.h),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width / 1.4,
                  child: Text(
                    "Select your Account to Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 30.sp, // Dynamic font size
                      fontWeight: FontWeight.w700,
                      height: 35 / 30,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildAccountsRow(
                          context,
                          0,
                          "Naveed Tejani/Naushaba Rajput",
                          "PK23HABB000123455671256",
                          "Gizri Sultan Branch",
                              () {
                            Navigator.push(
                              context,
                              Helper.createRoute(const Cheque()),
                            );
                          }),
                      SizedBox(height: 18.h), // Dynamic height
                      buildAccountsRow(
                          context,
                          1,
                          "Ahmed Abbas/Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "P.E.C.H.S. Branch",
                              () {
                            Navigator.push(
                              context,
                              Helper.createRoute(const Cheque()),
                            );
                          }),
                      SizedBox(height: 18.h), // Dynamic height
                      buildAccountsRow(
                          context,
                          2,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "DHA Phase V Branch",
                              () {
                            Navigator.push(
                              context,
                              Helper.createRoute(const Cheque()),
                            );
                          }),
                      SizedBox(height: 18.h), // Dynamic height
                      buildAccountsRow(
                          context,
                          3,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "Tipu Sultan Branch",
                              () {
                            Navigator.push(
                              context,
                              Helper.createRoute(const Cheque()),
                            );
                          }),
                      SizedBox(height: 18.h), // Dynamic height
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


