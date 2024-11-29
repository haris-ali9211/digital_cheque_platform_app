import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class ChequeDetails extends StatefulWidget {
  const ChequeDetails({super.key});

  @override
  State<ChequeDetails> createState() => _ChequeDetailsState();
}

class _ChequeDetailsState extends State<ChequeDetails> {
  @override
  Widget build(BuildContext context) {
    double appBarHeight = AppBar().preferredSize.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      bottomNavigationBar: Container(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
          child: ElevatedButton(
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (BuildContext context) => Cheque()),
              // );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: UtilsColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Continue",
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: UtilsColors.SecondaryText,
              ),
            ),
          ),
        ),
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
                    "Confirm the Cheque Details",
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container()
                  ],
                ),
              ),
            ),
          ],
        ),
      )),
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        // AppBar transparent
        leading: InkWell(
          onTap: () {
            Navigator.of(context).pop();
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
                        builder: (BuildContext context) => Service()),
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
