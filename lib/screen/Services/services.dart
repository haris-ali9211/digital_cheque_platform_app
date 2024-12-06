import 'package:digital_cheque_platform/screen/Accounts/account.dart';
import 'package:digital_cheque_platform/screen/gradientBackground.dart';
import 'package:digital_cheque_platform/utils/helper.dart';
import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:flutter/material.dart';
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
    double appBarHeight = AppBar().preferredSize.height;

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
                    width: 24, //SizeConfig.resizeWidth(5),
                    height: 24, //SizeConfig.resizeHeight(5),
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
          padding:
              EdgeInsets.only(right: 20.0, left: 20.0,
                  // top: appBarHeight * 1.9
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width / 1.3,
                  child: Text(
                    "Mobile Cheque Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      // height: 35 / 30,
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
                        52,
                        56, () {
                      Navigator.push(
                        context,
                        Helper.createRoute(const Account()),
                      );
                    }),
                    SizedBox(height: 16),
                    buildServices(
                        context,
                        "Issuance",
                        "Digitize and Issue paper cheque as issuer",
                        "assets/icons/issuance.png",
                        57,
                        57,
                        () {}),
                    SizedBox(height: 16),
                    buildServices(
                        context,
                        "Accept",
                        "Accept and Deposit digital cheque as beneficiary",
                        "assets/icons/accept.png",
                        43,
                        43,
                        () {}),
                    SizedBox(height: 16),
                    buildServices(
                        context,
                        "Authenticate",
                        "Review/Validate digitally deposit cheque as issuer",
                        "assets/icons/review.png",
                        50,
                        50,
                        () {}),
                    SizedBox(height: 16),
                    buildServices(
                        context,
                        "History",
                        "View Mobile Cheque Transaction History",
                        "assets/icons/history.png",
                        50,
                        50,
                        () {}),
                    SizedBox(
                      height: SizeConfig.resizeHeight(8),
                    ),
                    // Container(
                    //   width: 390,
                    //   height: 18,
                    //   child: Row(
                    //     mainAxisSize: MainAxisSize.min,
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     crossAxisAlignment: CrossAxisAlignment.end,
                    //     children: [
                    //      const Text(
                    //         'Powered by',
                    //         style: TextStyle(
                    //           color: Color(0xFF121212),
                    //           fontSize: 10,
                    //           fontFamily: 'Inter',
                    //           fontWeight: FontWeight.w400,
                    //           height: 0.08,
                    //         ),
                    //       ),
                    //       const SizedBox(width: 4),
                    //       Container(
                    //         width: 41.79,
                    //         height: 18,
                    //         decoration: BoxDecoration(
                    //           image: DecorationImage(
                    //             image: AssetImage('assets/icons/nift.png'),
                    //             fit: BoxFit.fill,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(
                        'Powered by',
                        style: TextStyle(
                          color: Color(0xFF121212),
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          // height: 0.08,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 0.0),
                            child: Image.asset(
                              'assets/icons/nift.png',
                              width: SizeConfig.resizeWidth(10),
                              height: SizeConfig.resizeHeight(10),
                              fit: BoxFit.contain,
                            ),
                          ),
                          Container(
                            height:8,
                          )
                        ],
                      )
                    ]),
                    SizedBox(
                      height: SizeConfig.resizeHeight(10),
                    ),
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );

  }
}
