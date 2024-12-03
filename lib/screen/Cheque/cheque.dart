import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../ChequeDetails/ChequeDetails.dart';
import '../gradientBackground.dart';

class Cheque extends StatefulWidget {
  const Cheque({super.key});

  @override
  State<Cheque> createState() => _ChequeState();
}

class _ChequeState extends State<Cheque> {
  @override
  Widget build(BuildContext context) {
    double appBarHeight = AppBar().preferredSize.height;

    DocumentScannerOptions documentOptions = DocumentScannerOptions(
      documentFormat: DocumentFormat.jpeg, // set output document format
      mode: ScannerMode.base, // to control what features are enabled
      pageLimit: 1, // setting a limit to the number of pages scanned
      isGalleryImport: false, // importing from the photo gallery
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: GradientBackground(
        child: Padding(
          padding:
              EdgeInsets.only(right: 20.0, left: 20.0, top: appBarHeight * 2),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 1.4,
                child: Text(
                  "Capture Cheque Front Side",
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
                  Container(
                    height: MediaQuery.of(context).size.height / 1.6,
                    padding:
                        EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: UtilsColors.white,
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      borderRadius: BorderRadius.circular(18.0),
                    ),
                    child: Column(
                      children: [
                        // Container(
                        //   height: MediaQuery.of(context).size.height / 5,
                        //   decoration: BoxDecoration(
                        //     color: UtilsColors.lightGray,
                        //     borderRadius: BorderRadius.circular(12.0),
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: SizeConfig.resizeHeight(3.0),
                        // ),
                        Container(
                          padding: EdgeInsets.all(20.0),
                          // Padding inside the container
                          height: MediaQuery.of(context).size.height / 2.4,
                          decoration: BoxDecoration(
                            color: UtilsColors.lightGray,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 25.0, horizontal: 30.0),
                          child: Text(
                            "Keep your cheque ready to scan Try to scan in the good lighting for better visibility",
                            style: GoogleFonts.roboto(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            5,
                            (index) => Row(
                              children: [
                                Container(
                                  width: 8.0,
                                  height: 8.0,
                                  decoration: BoxDecoration(
                                    color: UtilsColors.lightGray,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                if (index < 4) SizedBox(width: 8.0),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ))
          ]),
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
                Navigator.of(context).pop();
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
                    //   MaterialPageRoute(
                    //       builder: (BuildContext context) => Service()),
                    // );
                  },
                ),
              ),
            ),
          ]
      ),
      bottomNavigationBar: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
          child: ElevatedButton(
            onPressed: () async {
              // final scanner = DocumentScanner(
              //   options: documentOptions,
              // );
              //
              // final result = await scanner.scanDocument();
              //
              // if (result != null) {
              //   print("Result: ${result.images}");
              // }else{
              //   print("Result: null");
              // }
              // scanner.close();


              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) => ChequeDetails()),
              );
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
    );
  }
}
