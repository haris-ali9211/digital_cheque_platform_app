import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/helper.dart';
import '../../utils/size_config.dart';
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
        body:Padding(
          padding:
          EdgeInsets.only(right: 20.0, left: 20.0,
            // top: appBarHeight * 1.8
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: const EdgeInsets.only(bottom: 20.0, top:11),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width / 1.4,
                    child: Text(
                      "Select your Account to Deposit",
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
                      buildAccountsRow(
                          context,
                          0,
                          "Naveed Tejani/Naushaba Rajput",
                          "PK23HABB000123455671256",
                          "Gizri Sultan Branch", () {
                        Navigator.push(
                          context,
                          Helper.createRoute(const Cheque()),
                        );
                      }),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          context,
                          1,
                          "Ahmed Abbas/Naveed Tejani",
                          "PK23MEZN000123455671256", "P.E.C.H.S. Branch", () {
                        Navigator.push(
                          context,
                          Helper.createRoute(const Cheque()),
                        );
                      }),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          context,
                          2,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256", "DHA Phase V Branch", () {
                        Navigator.push(
                          context,
                          Helper.createRoute(const Cheque()),
                        );
                      }),
                      SizedBox(height: SizeConfig.resizeHeight(4)),
                      buildAccountsRow(
                          context,
                          3,
                          "Naveed Tejani",
                          "PK23MEZN000123455671256", "Tipu Sultan Branch", () {
                        Navigator.push(
                          context,
                          Helper.createRoute(const Cheque()),
                        );
                      }),
                      SizedBox(height: SizeConfig.resizeHeight(15)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}


