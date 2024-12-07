import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rive/rive.dart' as Rive;

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../Accounts/Component/widgets.dart';
import '../Transactions/transaction.dart';
import '../gradientBackground.dart';

class Deposit extends StatefulWidget {
  const Deposit({super.key});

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
              padding: EdgeInsets.only(
                right: 20.0, left: 20.0,
                // top: appBarHeight * 2
              ),
              child: Column(
                crossAxisAlignment  : CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(bottom: 20.0, top: 10.0),
                      child: SizedBox(
                        child: Text(
                          "Select your Account \nto Deposit",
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
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 13,
                                                      vertical: 4),
                                                  decoration: ShapeDecoration(
                                                    color: Color(0xFFF5F5F5),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              80),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        'BE123490',
                                                        style:
                                                            GoogleFonts.inter(
                                                          color:
                                                              Color(0xFF121212),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                        buildAccountsRow(
                            context,
                            0,
                            "Naveed Tejani",
                            "PK23HABB000123455671256",
                            "Gizri Sultan Branch", () {
                          // Navigator.push(
                          //   context,
                          //   Helper.createRoute(const Cheque()),
                          // );
                        }),
                        SizedBox(
                          height: SizeConfig.resizeHeight(30),
                        ),
                      ],
                    ),
                  ))
                ],
              ),
            ),
            bottomNavigationBar: Container(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 30.0),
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
                          Helper.createRoute(const Transaction()),
                        );
                      });
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: UtilsColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: UtilsColors.SecondaryText,
                    ),
                  ),
                ),
              ),
            ),
          ),

          if (isLoading)
            AnimatedOpacity(
              duration: const Duration(seconds: 10),
              curve: Curves.fastEaseInToSlowEaseOut,
              opacity: 0.5,
              child: Container(
                color: Colors.white,
                width: double.infinity,
                height: double.infinity,
                child: Container(),
              ),
            ),
          if (isLoading)
            Positioned(
              child: Center(
                  // Center horizontally
                  child: riveSuccessAnimation(context)
                  //     Container(
                  //   width: SizeConfig.resizeWidth(40),
                  //   height: SizeConfig.resizeHeight(40),
                  //   padding: EdgeInsets.all(SizeConfig.resizeWidth(12)),
                  //   decoration: BoxDecoration(
                  //     color: UtilsColors.white,
                  //     borderRadius: BorderRadius.circular(100.0),
                  //   ),
                  //   child: Image.asset(
                  //     "assets/icons/greenTick.png",
                  //     width: SizeConfig.resizeWidth(20),
                  //   ),
                  // )
                  ),
            ),
        ],
      ),
    );
  }
}
