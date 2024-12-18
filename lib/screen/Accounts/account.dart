import 'package:digital_cheque_platform/bloc/process_cheque/_bloc.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/static_data.dart';
import '../../utils/styles.dart';
import '../Cheque/cheque.dart';
import '../gradientBackground.dart';
import 'Component/widgets.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  int? selectedAccountIndex;

  @override
  Widget build(BuildContext context) {

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: false,
        appBar: Helper.buildAppBar(
          context,
          null,
          null,
          [
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: Colors.black,
                size: 30.sp, // Responsive icon size
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            Image.asset(
              'assets/icons/meezanBank.png',
              width: 136.w, // Dynamic width
              height: 40.8.h, // Dynamic height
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
                    width: 20.w, // Dynamic width
                    height: 20.h, // Dynamic height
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
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 20.h, top: 11.h),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width / 1.4,
                  child: Text(
                    "Select your Account to Deposit",
                    style: GoogleFonts.roboto(
                      fontSize: 30.sp, // Dynamic font size
                      fontWeight: FontWeight.w700,
                      height: 35 / 30,
                    ),
                  ),
                ),
              ),
              Expanded(
                  child: ListView.separated(
                shrinkWrap: true,
                itemCount: StaticData.accounts.length,
                itemBuilder: (context, index) {
                  final entry = StaticData.accounts.entries.elementAt(index);
                  return buildAccountsRow(
                      context,
                      entry.key,
                      entry.value['name'] as String,
                      entry.value['number'] as String,
                      entry.value['branch'] as String, () {
                    context
                        .read<ProcessChequeBloc>()
                        .add(SelectAccount(accountIndex: entry.key));
                    Navigator.push(
                      context,
                      Helper.createRoute(const Cheque()),
                    );
                  });
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 18.h);
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}


