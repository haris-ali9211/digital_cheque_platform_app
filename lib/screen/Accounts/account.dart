import 'package:digital_cheque_platform/screen/Cheque/cheque.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/size_config.dart';
import '../../utils/styles.dart';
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
    double appBarHeight = AppBar().preferredSize.height;

    void selectAccount(int index) {
      setState(() {
        selectedAccountIndex = index;
      });
    }

    return GradientBackground(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: AppBar(
          excludeHeaderSemantics: false,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.transparent,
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
                          builder: (BuildContext context) => Account()),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(

          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (BuildContext context) => Cheque()),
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
        body:GradientBackground(child:  Padding(
          padding:  EdgeInsets.only(right: 20.0, left: 20.0,top: appBarHeight * 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: const EdgeInsets.only(bottom: 20.0, top: 10.0),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width / 1.3,
                    child: Text(
                      "Select your Account to Deposit",
                      style: GoogleFonts.roboto(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        height: 30 / 30,
                      ),
                    ),
                  )),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildAccountsRow(
                          0,
                          "Naveed Tejani/Naushaba Rajput",
                          "PK23HABB000123455671256",
                          "Gizri Sultan Branch",
                          selectedAccountIndex ?? 0, (index) => selectAccount(index)),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          1,
                          "Ahmed Abbas/Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "P.E.C.H.S. Branch",
                          selectedAccountIndex ?? 0, (index) => selectAccount(index)),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          2,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "DHA Phase V Branch",
                          selectedAccountIndex ?? 0, (index) => selectAccount(index)),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          3,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256",
                          "Tipu Sultan Branch",
                          selectedAccountIndex ?? 0, (index) => selectAccount(index)),
                      SizedBox(height: SizeConfig.resizeHeight(15)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
