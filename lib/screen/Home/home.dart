import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../gradientBackground.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.transparent,

          leading: Icon(
            Icons.chevron_left,
            color: Colors.black,
            size: 35, // Adjust size as needed
          ),

          // Action widgets (usually icons on the right)
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                ),
                child: IconButton(
                  icon: Image.asset(
                    'assets/icons/home.png',
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                  ),
                  onPressed: () {
                    // Handle home icon press
                  },
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.only(right: 20.0, left: 20.0, top: 0.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Text(
                  "Digital Cheque Services",
                  style: GoogleFonts.roboto(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    height: 40 / 30,
                    decorationColor: Colors.black,
                  ),
                ),
              ),
              Expanded(child: SingleChildScrollView(
                child: Column(
                  children: [
                    buildServices(
                        "Deposit",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/deposit.png",
                        60,
                        60),
                    SizedBox(
                      height: 20,
                    ),
                    buildServices(
                        "Withdraw",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/issuance.png",
                        60,
                        60),
                    SizedBox(
                      height: 20,
                    ),
                    buildServices(
                        "Accept",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/accept.png",
                        50,
                        50),
                    SizedBox(
                      height: 20,
                    ),
                    buildServices(
                        "Review",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/review.png",
                        50,
                        50),
                    SizedBox(
                      height: 20,
                    ),
                    buildServices(
                        "History",
                        "Some details about how this feature will do. Some details about how this",
                        "assets/icons/history.png",
                        50,
                        50),
                    SizedBox(
                      height: 30,
                    ),
                   Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(
                        "Powered by",
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          decorationColor: Colors.black,
                        ),
                      ),
                      SizedBox(
                        width: 5,
                       ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 7.0),
                        child: Image.asset(
                          'assets/icons/nift.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                      ),
                     ]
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

  Widget buildServices(String title, String description, String image,
      double imageHeight, double imageWidth) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
        ),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1, // 1/4 of the total width
            child: Container(
              child: Image.asset(
                image,
                width: imageWidth,
                height: imageHeight,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            flex: 3, // 3/4 of the total width
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    decorationColor: Colors.black,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF787878),
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
