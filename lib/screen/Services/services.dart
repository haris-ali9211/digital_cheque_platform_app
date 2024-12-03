import 'package:digital_cheque_platform/utils/helper.dart';
import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:digital_cheque_platform/utils/styles.dart';
import 'package:digital_cheque_platform/screen/Accounts/account.dart';
import 'package:digital_cheque_platform/screen/gradientBackground.dart';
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

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: GradientBackground(
        child: Padding(
          padding:
              EdgeInsets.only(right: 20.0, left: 20.0, top: appBarHeight * 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width / 1.3,
                  child: Text(
                    "Mobile Cheque Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      height: 35 / 30,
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
                        60,
                        60, () {
                      Navigator.push(
                        context,
                        Helper.createRoute(const Account()),
                      );
                    }),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Issuance",
                        "Digitize and Issue paper cheque as issuer",
                        "assets/icons/issuance.png",
                        55,
                        55,
                        () {}),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Accept",
                        "Accept and Deposit digital cheque as beneficiary",
                        "assets/icons/accept.png",
                        40,
                        40,
                        () {}),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Authenticate",
                        "Review/Validate digitally deposit cheque as issuer",
                        "assets/icons/review.png",
                        50,
                        50,
                        () {}),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "History",
                        "View Mobile Cheque Transaction History",
                        "assets/icons/history.png",
                        50,
                        50,
                        () {}),
                    SizedBox(
                      height: SizeConfig.resizeHeight(10),
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(
                        "Powered by",
                        style: GoogleFonts.inter(
                          fontSize: SizeConfig.resizeFont(7),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: Image.asset(
                          'assets/icons/nift.png',
                          width: SizeConfig.resizeWidth(10),
                          height: SizeConfig.resizeHeight(10),
                          fit: BoxFit.contain,
                        ),
                      ),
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
      appBar: Helper.buildAppBar(
        context,
        null,
        null,
        [
          IconButton(
            icon: Icon(
              Icons.chevron_left,
              color: Colors.black,
              size: 35,
            ),
            onPressed: () {
              // Navigator.of(context).pop();
            },
          ),
          Image.asset(
            'assets/icons/meezanBank.png',
            width: SizeConfig.resizeWidth(40),
            height: SizeConfig.resizeHeight(40),
            fit: BoxFit.contain,
          ),Spacer(),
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
                  width: SizeConfig.resizeWidth(5),
                  height: SizeConfig.resizeHeight(5),
                  fit: BoxFit.contain,
                ),
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   Helper.createRoute(const Service()),
                  // );
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //       builder: (BuildContext context) => Service()),
                  // );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
