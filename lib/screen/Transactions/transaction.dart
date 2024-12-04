import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class Transaction extends StatefulWidget {
  const Transaction({super.key});

  @override
  State<Transaction> createState() => _TransactionState();
}

class _TransactionState extends State<Transaction> {
  @override
  Widget build(BuildContext context) {
    double appBarHeight = AppBar().preferredSize.height;

    return Scaffold(
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: Helper.buildAppBar(context, null, null, [
          IconButton(
            icon: Icon(
              Icons.chevron_left,
              color: Colors.black,
              size: 35,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          Image.asset(
            'assets/icons/meezanBank.png',
            width: SizeConfig.resizeWidth(40),
            height: SizeConfig.resizeHeight(40),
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
                  width: SizeConfig.resizeWidth(5),
                  height: SizeConfig.resizeHeight(5),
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
        ]),
        body: GradientBackground(
          child: Padding(
              padding: EdgeInsets.only(
                  right: 20.0, left: 20.0, top: appBarHeight * 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 15.0),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Transaction Successful",
                                style: GoogleFonts.roboto(
                                  fontSize: SizeConfig.resizeFont(17.5),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.resizeHeight(2),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(
                                              SizeConfig.resizeWidth(1)),
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius:
                                                BorderRadius.circular(80.0),
                                          ),
                                          child: Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: SizeConfig.resizeWidthConsole(3.2),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                          // width: ,
                                          child: VerticalDivider(
                                            color: Colors.green,width: 10,),
                                        ),
                                        SizedBox(
                                          height: 10,
                                          // width: ,
                                          child: VerticalDivider(
                                            color: Color(0xFFFFDF3E),width: 10,),
                                        ),
                                        Container(
                                          padding: EdgeInsets.all(
                                              SizeConfig.resizeWidth(1)),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                            BorderRadius.circular(80.0),
                                            border: Border.all(color: Color(0xFFFFDF3E))
                                          ),
                                          child: Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: SizeConfig.resizeWidthConsole(3.2),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: SizeConfig.resizeWidthConsole(3),
                                  ),
                                  Expanded(
                                    flex: 10,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Cheque Desposited",
                                          style: GoogleFonts.inter(
                                            fontSize:
                                                SizeConfig.resizeFontConsole(8.8),
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          "Reference: 234567891238123",
                                          style: GoogleFonts.inter(
                                            fontSize:
                                                SizeConfig.resizeFontConsole(8.8),
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Text(
                                          "25 12 2024 . 12:02 PM",
                                          style: GoogleFonts.inter(
                                            fontSize:
                                                SizeConfig.resizeFontConsole(8.8),
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        SizedBox(
                                          height: SizeConfig.resizeHeight(2),
                                        ),
                                        Text(
                                          "Waiting for Approval",
                                          style: GoogleFonts.inter(
                                            fontSize:
                                                SizeConfig.resizeFontConsole(8.8),
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: SizeConfig.resizeHeight(3),
                        ),
                        Container(
                          // height: MediaQuery.of(context).size.height / 1.6,
                          padding: EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 15.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                // Shadow color
                                offset: Offset(0, 10),
                                blurRadius: 20.0,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: SizeConfig.resizeWidth(2),
                                        horizontal:
                                            SizeConfig.resizeWidth(3.5)),
                                    decoration: BoxDecoration(
                                      color: UtilsColors.lightGray
                                          .withOpacity(0.5),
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
                                  color: UtilsColors.gray2,
                                ),
                              ),
                              Text(
                                "Faysal Bank",
                                style: GoogleFonts.inter(
                                  fontSize: SizeConfig.resizeFont(11),
                                  fontWeight: FontWeight.w400,
                                  color: UtilsColors.gray2,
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
                                    color: UtilsColors.gray2,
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
                          padding: EdgeInsets.symmetric(
                              vertical: 19.0, horizontal: 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                // Shadow color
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
                                    color: UtilsColors.gray2,
                                  ),
                                  softWrap: true,
                                  overflow: TextOverflow.visible,
                                ),
                                Text(
                                  "Meezan Bank",
                                  style: GoogleFonts.roboto(
                                    fontSize: SizeConfig.resizeFont(12),
                                    fontWeight: FontWeight.w400,
                                    color: UtilsColors.gray2,
                                  ),
                                  softWrap: true,
                                  overflow: TextOverflow.visible,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: SizeConfig.resizeHeight(8),
                        ),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding:
                                    EdgeInsets.all(SizeConfig.resizeWidth(3)),
                                decoration: BoxDecoration(
                                  color: UtilsColors.white,
                                  borderRadius: BorderRadius.circular(80.0),
                                ),
                                child: Image.asset(
                                  "assets/icons/share.png",
                                  width: SizeConfig.resizeWidth(5.5),
                                ),
                              ),
                              SizedBox(
                                width: SizeConfig.resizeWidth(3),
                              ),
                              Container(
                                padding:
                                    EdgeInsets.all(SizeConfig.resizeWidth(3)),
                                decoration: BoxDecoration(
                                  color: UtilsColors.white,
                                  borderRadius: BorderRadius.circular(80.0),
                                ),
                                child: Image.asset(
                                  "assets/icons/download.png",
                                  width: SizeConfig.resizeWidth(5.5),
                                ),
                              ),
                            ]),
                        SizedBox(
                          height: SizeConfig.resizeHeight(2),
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
                          height: SizeConfig.resizeHeight(30),
                        ),
                      ],
                    ),
                  ))
                ],
              )),
        ));
  }
}
