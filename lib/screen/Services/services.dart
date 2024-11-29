import 'package:digital_cheque_platform/screen/Accounts/account.dart';
import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/styles.dart';
import '../gradientBackground.dart';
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
                    "Digital Cheque Services",
                    style: GoogleFonts.roboto(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      height: 30 / 30,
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
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/deposit.png",
                        60,
                        60),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Withdraw",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/issuance.png",
                        60,
                        60),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Accept",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/accept.png",
                        50,
                        50),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "Review",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/review.png",
                        50,
                        50),
                    SizedBox(height: SizeConfig.resizeHeight(5)),
                    buildServices(
                        context,
                        "History",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/history.png",
                        50,
                        50),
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
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
      appBar: AppBar(
        excludeHeaderSemantics: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () {
            // Navigator.of(context).pop();
          },
          child: Icon(
            Icons.chevron_left,
            color: Colors.black,
            size: 35,
          ),
        ),
        actions: [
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) => Account()),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
