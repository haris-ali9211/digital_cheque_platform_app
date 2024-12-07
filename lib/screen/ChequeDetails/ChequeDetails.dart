import 'package:digital_cheque_platform/screen/Deposit/deposit.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../utils/helper.dart';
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
    String currencyTextInputFormatter(String input) {
      final NumberFormat formatter = NumberFormat("#,##0", "en_US");
      String numericString = input.replaceAll(RegExp(r'[^0-9]'), '');

      if (numericString.isEmpty) {
        return '';
      }
      return formatter.format(int.tryParse(numericString) ?? 0);
    }

    void showDatePicker() {
      showDialog(
        context: context,
        builder: (context) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0),
            child: Stack(
              children: [
                Positioned(
                  bottom: SizeConfig.resizeHeight(4),
                  left: 0,
                  right: 0,
                  child: Material(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32.0),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                      child: Column(
                        children: [
                          SizedBox(
                            height: SizeConfig.resizeHeight(3),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                             GestureDetector(
                               onTap: () {
                                 Navigator.pop(context);
                               },
                               child: Container(
                                 padding: EdgeInsets.all(10.0),
                                 decoration: BoxDecoration(
                                   shape: BoxShape.circle,
                                   color: UtilsColors.lightGray
                                 ),
                                 child: Icon(
                                   Icons.close,
                                   size: SizeConfig.resizeHeight(4),
                                 ),
                               ),
                             )
                            ],
                          ),
                          SizedBox(
                            height: SizeConfig.resizeHeight(3),
                          ),
                          SfDateRangePicker(
                            view: DateRangePickerView.month,
                            enablePastDates: true,
                            showActionButtons: false,
                            showNavigationArrow: true,
                            enableMultiView: false,
                            allowViewNavigation: false,
                            selectionShape: DateRangePickerSelectionShape.circle,
                            selectionColor: UtilsColors.primary,
                            backgroundColor: Colors.white,
                            todayHighlightColor: UtilsColors.primary,
                            monthViewSettings: DateRangePickerMonthViewSettings(
                              firstDayOfWeek: 7,
                              viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                backgroundColor: Colors.white,
                                textStyle: GoogleFonts.inter(
                                  fontSize: SizeConfig.resizeFont(13),
                                  fontWeight: FontWeight.w400,
                                  color: UtilsColors.gray,
                                ),
                              ),
                            ),
                            initialDisplayDate: DateTime.now(),
                            monthCellStyle: DateRangePickerMonthCellStyle(
                              textStyle: GoogleFonts.inter(
                                fontSize: SizeConfig.resizeFont(13),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            headerStyle: DateRangePickerHeaderStyle(
                              backgroundColor: Colors.white,
                              textStyle: GoogleFonts.inter(
                                fontSize: SizeConfig.resizeFont(15),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            selectionMode: DateRangePickerSelectionMode.single,
                            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                              print(args.value); // Debugging
                            },
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: false,
        extendBody: true,
        bottomNavigationBar: Container(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    Helper.createRoute(const Deposit())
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
                "Confirm",
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: UtilsColors.SecondaryText,
                ),
              ),
            ),
          ),
        ),
        body: Padding(
          padding:
          EdgeInsets.only(right: 20.0, left: 20.0,
              // top: appBarHeight * 2
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: const EdgeInsets.only(bottom: 20.0, top: 10.0),
                  child: SizedBox(
                    child: Text(
                      "Confirm the Cheque \nDetails",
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
                                fontSize: SizeConfig.resizeFont(17),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          isDense: false, // Reduces the vertical height slightly
                        ),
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
                        onTap: () {
                          showDatePicker();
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
                            padding: EdgeInsets.symmetric(
                              vertical: SizeConfig.resizeHeight(1),
                              horizontal: SizeConfig.resizeWidth(1),
                            ),
                            child: Padding(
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
                                    height: SizeConfig.resizeHeight(6),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),

            ],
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
      ),

    );
  }
}
