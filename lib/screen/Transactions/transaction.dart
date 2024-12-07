import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../Accounts/Component/widgets.dart';
import '../gradientBackground.dart';

class Transaction extends StatefulWidget {
  const Transaction({super.key});

  @override
  State<Transaction> createState() => _TransactionState();
}

class _TransactionState extends State<Transaction> {
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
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
                      width: 20, //SizeConfig.resizeWidth(5),
                      height: 20, //SizeConfig.resizeHeight(5),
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
                const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 5),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      decoration: ShapeDecoration(
                        color: Colors.grey.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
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
                              fontSize: 24,
                              // fontFamily: 'Roboto',
                              fontWeight: FontWeight.w700,
                              // height: 0.05,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 17,
                                    width: 17,
                                    // padding: const EdgeInsets.all(8),
                                    decoration: ShapeDecoration(
                                      color: Colors.green,
                                      shape: OvalBorder(
                                        side: BorderSide(width: 2, color: Colors.green),
                                      ),
                                    ),
                                    child:  Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    'Cheque Desposited',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xFF121212),
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      // height: 0.12,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 17,
                                    width: 17,
                                    // padding: const EdgeInsets.all(8),
                                    // decoration: ShapeDecoration(
                                    //   color: Colors.green,
                                    //   shape: OvalBorder(
                                    //     side: BorderSide(
                                    //         width: 2, color: Colors.green),
                                    //   ),
                                    // ),
                                    child: VerticalDivider(
                                      thickness: 2,
                                      color: Colors.green,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    'Reference: 234567891238123',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xFF121212),
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      // height: 0.12,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 17,
                                    width: 17,
                                    child: Column(children: [
                                      Container(
                                        height: 8.5,
                                        width: 8.5,
                                        child: VerticalDivider(
                                          thickness: 2,
                                          color: Colors.green,
                                        ),
                                      ),
                                      Container(
                                        height: 8.5,
                                        width: 8.5,
                                        child: VerticalDivider(
                                          thickness: 2,
                                          color: Colors.yellow,
                                        ),
                                      ),
                                    ]),
                                  ),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    '25 12 2024 . 12:02 PM',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xFF121212),
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      // height: 0.12,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 12,
                                child: Row(
                                  children: [
                                    Container(
                                        height: 17,
                                        width: 17,
                                        child: VerticalDivider(
                                          thickness: 2,
                                          color: Colors.yellow,
                                        ))
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 17,
                                    width: 17,
                                    padding: const EdgeInsets.all(8),
                                    decoration: ShapeDecoration(
                                      color: Colors.white,
                                      shape: OvalBorder(
                                        side: BorderSide(
                                            width: 2, color: Colors.yellow),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    'Waiting for Approval',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xFF121212),
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      // height: 0.12,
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
                    Container(
                      // width: 350,
                      // height: 261,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 18),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        shadows: [
                          BoxShadow(
                            color: Color(0x07000000),
                            blurRadius: 8,
                            offset: Offset(0, 9),
                            spreadRadius: 0,
                          ),
                          BoxShadow(
                            color: Color(0x07000000),
                            blurRadius: 3,
                            offset: Offset(0, 2),
                            spreadRadius: 0,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: double.infinity,
                            // height: 94,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: double.infinity,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 13,
                                                      vertical: 4),
                                              decoration: ShapeDecoration(
                                                color: Color(0xFFF5F5F5),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(80),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'BE123490',
                                                    style: GoogleFonts.inter(
                                                      color: Color(0xFF121212),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      // height: 0.11,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '28/03/2024',
                                        style: GoogleFonts.inter(
                                          color: Color(0xFF121212),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          // height: 0.11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '1,000,000',
                                  style: GoogleFonts.inter(
                                    color: Color(0xFF333333),
                                    fontSize: 48,
                                    // fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    // height: 0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 25),
                          Container(
                            width: double.infinity,
                            // height: 106,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: double.infinity,
                                  // height: 74,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'MUSHTAQ AHMED',
                                        style: GoogleFonts.roboto(
                                          color: Color(0xFF121212),
                                          fontSize: 18,
                                          // fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w600,
                                          // height: 0.08,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      SizedBox(
                                        width: double.infinity,
                                        child: Text(
                                          'PK52ODBK0000107000222153',
                                          style: GoogleFonts.inter(
                                            color: Color(0xFF777777),
                                            fontSize: 16,
                                            // fontFamily: 'Inter',
                                            fontWeight: FontWeight.w400,
                                            // height: 0.09,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      SizedBox(
                                        width: double.infinity,
                                        child: Text(
                                          'Faysal Bank',
                                          style: GoogleFonts.inter(
                                            color: Color(0xFF777777),
                                            fontSize: 16,
                                            // fontFamily: 'Inter',
                                            fontWeight: FontWeight.w400,
                                            // height: 0.09,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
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
                        ],
                      ),
                    ),
                    SizedBox(
                      height: SizeConfig.resizeHeight(5),
                    ),
                    Image.asset(
                      "assets/icons/south.png",
                      width: SizeConfig.resizeWidth(4),
                    ),
                    SizedBox(
                      height: SizeConfig.resizeHeight(5),
                    ),
                    buildAccountsRow(context, 0, "Naveed Tejani",
                        "PK23HABB000123455671256", "Gizri Sultan Branch", () {
                      // Navigator.push(
                      //   context,
                      //   Helper.createRoute(const Cheque()),
                      // );
                    }),
                    SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          padding: const EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(180),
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
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(),
                                child: Image.asset(
                                  "assets/icons/share.png",
                                  fit: BoxFit.cover,
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          padding: const EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(180),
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
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(),
                                child: Image.asset(
                                  "assets/icons/download.png",
                                  fit: BoxFit.cover,
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4,
                    ),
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
                            height: 8,
                          )
                        ],
                      )
                    ]),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
