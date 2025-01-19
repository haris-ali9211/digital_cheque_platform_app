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
  late TextEditingController _amountTextController;
  late TextEditingController _payeeTextController;

  FocusNode _accountFocusNode = FocusNode();
  FocusNode _payeeFocusNode = FocusNode();

  late FocusNode _focusNode;
  late String selectedDate;

  String currencyTextInputFormatter(String value) {
    // Remove any existing commas
    value = value.replaceAll(',', '');

    // Parse the number and format it
    if (value.isNotEmpty) {
      final formatter = NumberFormat("#,###");
      return formatter.format(int.parse(value));
    }
    return '';
  }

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
      if (chequeData.amountNumeric != "" && chequeData.amountNumeric != null) {
        _amountTextController = TextEditingController(
            text: currencyTextInputFormatter(chequeData.amountNumeric ?? ""));
      }
      _payeeTextController = TextEditingController(text:  chequeData.payeeName);

      try {
        selectedDate = (chequeData.date != null && chequeData.date.isNotEmpty)
            ? DateFormat("dd/MM/yyyy").format(DateFormat("dd-MM-yyyy").parse(chequeData.date))
            : DateFormat("dd/MM/yyyy").format(DateTime.now());
      } catch (e) {
        selectedDate = DateFormat("dd-MM-yyyy").format(DateTime.now());
      }
    }

    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _amountTextController.dispose();
    _payeeTextController.dispose();

    _payeeFocusNode.dispose();
    _accountFocusNode.dispose();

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
    print(" amount: ${chequeData?.amountNumeric}");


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
                              initialSelectedDate: DateTime.tryParse(
                                      selectedDate.replaceAll('-', '/')) ??
                                  DateTime.now(),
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
                                DateTime selectedDateTime = args.value;
                                String formattedDate = DateFormat("dd/MM/yyyy").format(selectedDateTime);
                                setState(() {
                                  selectedDate = formattedDate;
                                });
                                Navigator.pop(context);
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
                extractedMicr: chequeData?.micrCode,
                extractedAmount: _amountTextController.text,
                extractedDate: selectedDate.isNotEmpty?selectedDate: chequeData?.date,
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
                'Confirm',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: UtilsColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                )),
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
                  "Review Cheque \nDetails",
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
                        controller: _amountTextController,
                        focusNode: _accountFocusNode,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          setState(() {
                            final newText = currencyTextInputFormatter(value);
                            _amountTextController.value = TextEditingValue(
                              text: newText,
                              selection: TextSelection.collapsed(
                                  offset: newText.length),
                            );
                          });
                        },
                        decoration: InputDecoration(
                          hintText: "Please enter amount",
                          hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w200,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          suffixIcon: Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "PKR",
                              style: GoogleFonts.roboto(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      // SizedBox(height: 20.h),
                      // Padding(
                      //   padding: EdgeInsets.only(bottom: 10.h),
                      //   child: Text(
                      //     "Payee",
                      //     style: GoogleFonts.inter(
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.w400,
                      //       color: Colors.black,
                      //     ),
                      //   ),
                      // ),
                      // TextFormField(
                      //   controller: _payeeTextController,
                      //   focusNode: _payeeFocusNode,
                      //   keyboardType: TextInputType.text,
                      //   onChanged: (value) {
                      //     // setState(() {
                      //     //   final newText = currencyTextInputFormatter(value);
                      //     //   _amountTextController.value = TextEditingValue(
                      //     //     text: newText,
                      //     //     selection: TextSelection.collapsed(
                      //     //         offset: newText.length),
                      //     //   );
                      //     // });
                      //   },
                      //   decoration: InputDecoration(
                      //     hintText: "Please enter payee name",
                      //     hintStyle: GoogleFonts.inter(
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.w200,
                      //     ),
                      //     contentPadding: EdgeInsets.symmetric(
                      //         vertical: 10, horizontal: 10),
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.all(Radius.circular(8)),
                      //     ),
                      //     filled: true,
                      //     fillColor: Colors.white,
                      //     // suffixIcon: Padding(
                      //     //   padding: EdgeInsets.all(10),
                      //     //   child: Text(
                      //     //     "PKR",
                      //     //     style: GoogleFonts.roboto(
                      //     //       fontSize: 22,
                      //     //       fontWeight: FontWeight.w600,
                      //     //     ),
                      //     //   ),
                      //     // ),
                      //   ),
                      //   style: TextStyle(
                      //     color: Colors.black,
                      //     fontSize: 14.sp,
                      //     fontWeight: FontWeight.w400,
                      //   ),
                      // ),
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
                                  selectedDate.isNotEmpty ? selectedDate :
                                  (chequeData?.date != null && (chequeData?.date ?? "").isNotEmpty
                                      ? DateFormat("dd/MM/yyyy").format(DateFormat("dd/MM/yyyy").parse(chequeData!.date))
                                      : "Please select date"),
                                  style: GoogleFonts.inter(
                                    fontSize: 16.sp,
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
        appBar: AppBar(
          leading: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Icon(
                    Icons.chevron_left,
                    color: Colors.black,
                    size: 24.sp,
                  ),
                ),
                Image.asset(
                  'assets/icons/meezanBank.png',
                  width: 136.w,
                ),
              ],
            ),
          ),
          title: SizedBox.shrink(),
          actions: [
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: EdgeInsets.symmetric(
                        horizontal: 10.w, vertical: 10.h),
                    // backgroundColor:                   UtilsColors.primary,
                    overlayColor: UtilsColors.primary),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    Helper.createRoute(const Service()),
                        (route) => false,
                  );
                },
                child: Image.asset(
                  'assets/icons/home.png',
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.contain,
                )),
          ],
        ),
      ),
    );
  }
}
