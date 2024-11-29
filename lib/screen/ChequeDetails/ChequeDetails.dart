import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../utils/size_config.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class ChequeDetails extends StatefulWidget {
  const ChequeDetails({super.key});

  @override
  State<ChequeDetails> createState() => _ChequeDetailsState();
}

class _ChequeDetailsState extends State<ChequeDetails> {

  late TextEditingController _textController;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double appBarHeight = AppBar().preferredSize.height;

    String currencyTextInputFormatter(String input) {
      final NumberFormat formatter = NumberFormat("#,##0", "en_US");

      String numericString = input.replaceAll(RegExp(r'[^0-9]'), '');

      if (numericString.isEmpty) {
        return '';
      }

      // Format the numeric string
      return formatter.format(int.tryParse(numericString) ?? 0);
    }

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
                    Padding(
                      padding:  EdgeInsets.only(bottom: SizeConfig.resizeFont(5)),
                      child: Text(
                        "Amount",
                        style: GoogleFonts.inter(
                          fontSize: SizeConfig.resizeFont(11),
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: _textController,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        setState(() {
                          _textController.text = currencyTextInputFormatter(value);
                          _textController.selection = TextSelection.collapsed(
                            offset: _textController.text.length,
                          );
                        });
                      },

                      // Error message display
                      forceErrorText: _textController.text.isEmpty
                          ? "Please enter amount"
                          : null,

                      // Decoration (visual appearance)
                      decoration: InputDecoration(
                        hintText: "Please enter amount",
                        hintStyle: GoogleFonts.inter(
                          fontSize: SizeConfig.resizeFont(12),
                          fontWeight: FontWeight.w200,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 10.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            "PKR",
                            style: GoogleFonts.roboto(
                              fontSize: SizeConfig.resizeFont(18),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        isDense: false, // Reduces the vertical height slightly
                      ),

                      // Text style for user input
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: _textController.text.isEmpty ? SizeConfig.resizeFont(12) : SizeConfig.resizeFont(25),
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(
                      height: SizeConfig.resizeHeight(5),
                    ),
                    Padding(
                      padding:  EdgeInsets.only(bottom: SizeConfig.resizeFont(5)),
                      child: Text(
                        "Date",
                        style: GoogleFonts.inter(
                          fontSize: SizeConfig.resizeFont(11),
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        showDialog(
                          context: context,
                          builder: (ctxt) => AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0), // Rounded corners
                            ),
                            title: Text(
                              "Text Dialog",
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "This is a custom dialog with additional content.",
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    color: Colors.black54,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Image.asset(
                                  'assets/icons/calendar.png', // Use any image from assets
                                  width: 50,
                                  height: 50,
                                ),
                              ],
                            ),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(ctxt).pop(); // Dismiss the dialog
                                },
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Colors.red, // Button color
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.of(ctxt).pop(); // Dismiss the dialog
                                },
                                child: Text(
                                  "Confirm",
                                  style: TextStyle(
                                    color: Colors.white, // Button text color
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green, // Button background color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                      },
                      child: Container(
                        width: double.infinity,
                        height: SizeConfig.resizeWidth(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                        ),
                        child: Padding(
                          padding:  EdgeInsets.symmetric(vertical: SizeConfig.resizeHeight(1), horizontal: SizeConfig.resizeWidth(1)),
                          child:Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "28/03/2024",
                                  style: GoogleFonts.inter(
                                    fontSize: SizeConfig.resizeFont(11),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                               Image.asset(
                                 'assets/icons/calendar.png',
                                 width: SizeConfig.resizeWidth(6),
                                 height: SizeConfig.resizeHeight(6),)
                              ],
                            ),
                          ),)
                        ),
                    )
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
