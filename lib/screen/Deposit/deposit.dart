import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class Deposit extends StatefulWidget {
  const Deposit({super.key});

  @override
  State<Deposit> createState() => _DepositState();
}

class _DepositState extends State<Deposit> {
  @override
  Widget build(BuildContext context) {
    double appBarHeight = AppBar().preferredSize.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: Helper.buildAppBar(
        context,
        null,
        () {
          Navigator.of(context).pop();
        },
        [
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
                        builder: (BuildContext context) => Service()),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: GradientBackground(
        child: Padding(
          padding:
              EdgeInsets.only(right: 20.0, left: 20.0, top: appBarHeight * 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: const EdgeInsets.only(bottom: 20.0, top: 10.0),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width / 1.3,
                    child: Text(
                      "Select your Account to Deposit",
                      style: GoogleFonts.roboto(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        height: 35 / 30,
                      ),
                    ),
                  )),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      // height: MediaQuery.of(context).size.height / 1.6,
                      padding: EdgeInsets.symmetric(
                          vertical: 15.0, horizontal: 15.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1), // Shadow color
                            offset: Offset(0, 10),
                            blurRadius: 20.0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: SizeConfig.resizeWidth(2),
                                    horizontal: SizeConfig.resizeWidth(3.5)),
                                decoration: BoxDecoration(
                                  color: UtilsColors.lightGray.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(80.0),
                                ),
                                child: Text(
                                  "BE123490",
                                  style: GoogleFonts.roboto(
                                    fontSize: SizeConfig.resizeFont(10),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                "28/03/2024",
                                style: GoogleFonts.roboto(
                                  fontSize: SizeConfig.resizeFont(11),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: SizeConfig.resizeHeight(2),
                          ),
                          Text(
                            "1,000,000",
                            style: GoogleFonts.inter(
                              fontSize: SizeConfig.resizeFont(30),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.resizeHeight(4),
                          ),
                          Text(
                            "MUSHTAQ AHMED",
                            style: GoogleFonts.inter(
                              fontSize: SizeConfig.resizeFont(14),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "PK52ODBK0000107000222153",
                            style: GoogleFonts.inter(
                              fontSize: SizeConfig.resizeFont(13),
                              fontWeight: FontWeight.w400,
                              color: UtilsColors.Gray2,
                            ),
                          ),
                          Text(
                            "Faysal Bank",
                            style: GoogleFonts.inter(
                              fontSize: SizeConfig.resizeFont(11),
                              fontWeight: FontWeight.w400,
                              color: UtilsColors.Gray2,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.resizeHeight(2),
                          ),
                          Text("582521d360540506b005067901ad234",
                              style: TextStyle(
                                fontFamily: 'MICR',
                                fontSize: SizeConfig.resizeFont(15),
                                fontWeight: FontWeight.w600,
                                color: UtilsColors.Gray2,
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: SizeConfig.resizeHeight(8),
                    ),
                    Image.asset(
                      "assets/icons/south.png",
                      width: SizeConfig.resizeWidth(4),
                    ),
                    SizedBox(
                      height: SizeConfig.resizeHeight(8),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 19.0, horizontal: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1), // Shadow color
                            offset: Offset(0, 10),
                            blurRadius: 20.0,
                          ),
                        ],
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Naveed Tejani",
                              style: GoogleFonts.roboto(
                                fontSize: SizeConfig.resizeFont(14),
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              softWrap: true,
                              overflow: TextOverflow.visible,
                            ),
                            Text(
                              "PK23MEZN000123455671256",
                              style: GoogleFonts.roboto(
                                fontSize: SizeConfig.resizeFont(12),
                                fontWeight: FontWeight.w400,
                                color: UtilsColors.Gray2,
                              ),
                              softWrap: true,
                              overflow: TextOverflow.visible,
                            ),
                            Text(
                              "Meezan Bank",
                              style: GoogleFonts.roboto(
                                fontSize: SizeConfig.resizeFont(12),
                                fontWeight: FontWeight.w400,
                                color: UtilsColors.Gray2,
                              ),
                              softWrap: true,
                              overflow: TextOverflow.visible,
                            ),
                          ],
                        ),
                      ),
                    )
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
