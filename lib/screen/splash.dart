import 'dart:async';

// Alias the imports to avoid conflict
import 'package:digital_cheque_platform/bloc/config/_bloc.dart';
import 'package:digital_cheque_platform/screen/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../utils/helper.dart';
import '../utils/size_config.dart';
import 'gradientBackground.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late bool _visible;

  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  @override
  void initState() {
    super.initState();

    _visible = false;
    Timer(const Duration(seconds: 1), () {
      setState(() {
        _visible = true;
      });
    });

    context.read<ConfigBloc>().add(
          const GenerateToken(
            client_id: "client_id",
            client_secret: "client_secret",
          ),
        );

    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  Future<void> goToHomeScreen() async {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        Helper.createRoute(const Service()),
      );
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (BuildContext context) => Service()), // Use 'services' alias
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    SizeConfig().init(context);

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedOpacity(
          opacity: _visible ? 1.0 : 0.0,
          duration: Duration(seconds: 1),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              // Column directly inside AnimatedOpacity
              mainAxisAlignment: MainAxisAlignment.center, // Center items
              children: [
                BlocListener<ConfigBloc, ConfigState>(
                  listener: (context, state) {
                    if (state is FetchConfigSettingStateFailed) {
                      Helper.showToast(
                        context: null,
                        message: "Something went wrong.",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );
                    }
                    if (state is FetchConfigSettingStateLoaded) {
                      goToHomeScreen();
                    }

                    if(state is GenerateTokenStateFailed){
                      Helper.showToast(
                        context: null,
                        message: "Something went wrong.",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );
                    }
                    if (state is GenerateTokenStateLoaded) {
                      context.read<ConfigBloc>().add(
                            FetchConfigSetting(),
                          );
                    }
                  },
                  child: Container(),
                ),
                Image.asset(
                  'assets/icons/meezanBank.png',
                  width: SizeConfig.resizeWidth(45),
                  // height: SizeConfig.resizeHeight(50),
                  fit: BoxFit.contain,
                ),
                SizedBox(
                  height: SizeConfig.resizeHeight(5),
                ),
                Text(
                  "Digital Cheque Platform",
                  style: GoogleFonts.poppins(fontSize: SizeConfig.resizeFont(15)),
                ),
                Text(
                  "Version ${_packageInfo.version}",
                  style: GoogleFonts.poppins(fontSize: SizeConfig.resizeFont(10)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
