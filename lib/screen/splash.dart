import 'dart:async';

import 'package:digital_cheque_platform/bloc/NIFT/_bloc.dart';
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
  bool isError = false;
  String? errorMessage;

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
      // setState(() {
        _visible = true;
      // });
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
          duration: const Duration(seconds: 1),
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

                      setState(() {
                        isError = true;
                        errorMessage =
                            state.configStateModel.errorMessage ?? "";
                      });
                    }
                    if (state is FetchConfigSettingStateLoaded) {
                      // context.read<NIFTBloc>().add(NIFTAuthenticate(
                      //       "704659ca-316e-48fd-b87c-75bce3eb25f5",
                      //       "92cc5112-5b91-44c8-9406-45024e5df215",
                      //       "0001",
                      //       "4219876578907",
                      //     ));
                      goToHomeScreen();
                    }

                    if(state is GenerateTokenStateFailed){
                      Helper.showToast(
                        context: null,
                        message: "Something went wrong.",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );

                      setState(() {
                        isError = true;
                        errorMessage =
                            state.configStateModel.errorMessage ?? "";
                      });
                    }
                    if (state is GenerateTokenStateLoaded) {
                      context.read<ConfigBloc>().add(
                            FetchConfigSetting(),
                          );
                    }
                  },
                  child: Container(),
                ),
                BlocListener<NIFTBloc, NIFTState>(
                  listener: (context, state) {
                    if (state is NIFTAuthenticatedFailed) {
                      Helper.showToast(
                        context: null,
                        message: "Something went wrong.",
                        icon: Icons.error,
                        primaryColor: Colors.red,
                      );
                      setState(() {
                        isError = true;
                        errorMessage = state.niftStateModel.errorMessage ?? "";
                      });
                    }
                    if (state is NIFTAuthenticatedLoaded) {
                      goToHomeScreen();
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
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 12,
                  width: 12,
                  child: isError
                      ? Icon(
                          Icons.error,
                          color: Colors.red,
                        )
                      : CircularProgressIndicator(
                          color: Colors.black.withOpacity(0.9),
                    strokeWidth: 1.0,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
