import 'package:digital_cheque_platform/screen/Deposit/deposit.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../bloc/process_cheque/_bloc.dart';
import '../../utils/helper.dart';
import '../../utils/styles.dart';
import '../gradientBackground.dart';

class ChequeDetails extends StatefulWidget {
  const ChequeDetails({
    super.key,
  });

  @override
  State<ChequeDetails> createState() => _ChequeDetailsState();
}

class _ChequeDetailsState extends State<ChequeDetails> {
  late TextEditingController _textController;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    final chequeData = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .chequeDetailsParseWithGPT;

    if (chequeData != null) {
      // String amount = Helper.extractNumberFromText(
      //         chequeData.amountNumeric) ??
      //     "";
      _textController = TextEditingController(text:  chequeData.amountNumeric);
    }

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

    final chequeData = context
        .read<ProcessChequeBloc>()
        .state
        .processChequeStateModel
        .chequeDetailsParseWithGPT;

    // String amount = Helper.extractNumberFromText(
    //     chequeData?.amountNumeric) ?? "";
    //
    // print(" amount: $amount");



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
          return Container(
            // width: 358.w,
            height: 409.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 40.h,
                    left: 0,
                    right: 0,
                    child: Material(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32.r),
                      ),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                        child: Column(
                          children: [
                            SizedBox(height: 12.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(10.w),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: UtilsColors.lightGray,
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      size: 16.sp,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 12.h),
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
                                    fontSize: 16.71.sp,
                                    fontWeight: FontWeight.w400,
                                    color: UtilsColors.primary,
                                  ),
                                ),
                              ),
                              initialDisplayDate: DateTime.now(),
                              monthCellStyle: DateRangePickerMonthCellStyle(
                                textStyle: GoogleFonts.inter(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              headerStyle: DateRangePickerHeaderStyle(
                                backgroundColor: Colors.white,
                                textStyle: GoogleFonts.inter(
                                  fontSize: 19.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              selectionMode: DateRangePickerSelectionMode.single,
                              selectableDayPredicate: (DateTime day) => day.day != 15,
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
            ),
          );
        },
      );
    }

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(context, Helper.createRoute( Deposit(
                extractedMicr: chequeData?.amountNumeric,
                extractedAmount: _textController.text,
              )));
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              backgroundColor: UtilsColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              "Confirm",
              style: GoogleFonts.roboto(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: UtilsColors.SecondaryText,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 20.h, top: 10.h),
                child: Text(
                  "Confirm the Cheque \nDetails",
                  style: GoogleFonts.roboto(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Text(
                          "Amount",
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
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
                        decoration: InputDecoration(
                          hintText: "Please enter amount",
                          hintStyle: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w200,
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8.r)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          suffixIcon: Padding(
                            padding: EdgeInsets.all(10.w),
                            child: Text(
                              "PKR",
                              style: GoogleFonts.roboto(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Text(
                          "Date",
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: showDatePicker,
                        child: Container(
                          width: double.infinity,
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: Colors.grey,
                              width: 1.w,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "28/03/2024",
                                  style: GoogleFonts.inter(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                Image.asset(
                                  'assets/icons/calendar.png',
                                  width: 24.w,
                                  height: 24.h,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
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
                size: 30.sp,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            Image.asset(
              'assets/icons/meezanBank.png',
              width: 136.w,
              height: 40.8.h,
              fit: BoxFit.contain,
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: UtilsColors.white,
                ),
                child: IconButton(
                  icon: Image.asset(
                    'assets/icons/home.png',
                    width: 20.w,
                    height: 20.h,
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
