import 'dart:ui';

import 'package:digital_cheque_platform/repository/NIFT.dart';
import 'package:digital_cheque_platform/repository/config.dart';
import 'package:digital_cheque_platform/repository/processCheque.dart';
import 'package:digital_cheque_platform/screen/splash.dart';
import 'package:digital_cheque_platform/utils/static_data.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

import 'bloc/NIFT/_bloc.dart';
import 'bloc/config/_bloc.dart';
import 'bloc/process_cheque/_bloc.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  ProcessChequeRepository processChequeRepository = ProcessChequeRepository();
  ConfigRepository configRepository = ConfigRepository();
  NIFTRepository niftRepository = NIFTRepository();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
      BlocProvider<ProcessChequeBloc>(
          create: (BuildContext context) => ProcessChequeBloc(
                processChequeRepository: processChequeRepository)),
        BlocProvider<ConfigBloc>(
            create: (BuildContext context) =>
                ConfigBloc(configRepository: configRepository)),
        BlocProvider<NIFTBloc>(
            create: (BuildContext context) =>
                NIFTBloc(niftRepository: niftRepository)),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844), // iPhone 13 / 14 design size
      minTextAdapt: true, // Adapt text to smaller screens
      splitScreenMode: true, // Handles split screen on tablets
      builder: (context, child) {
        return ToastificationWrapper(
          child: MaterialApp(
            title: 'Digital Cheque',
            debugShowCheckedModeBanner: false,
            scaffoldMessengerKey: StaticData.rootScaffoldMessengerKey,
            theme: ThemeData(
              visualDensity: VisualDensity.adaptivePlatformDensity,
              primaryColor: Color(0xFFFFFFFF),
              inputDecorationTheme: buildInputDecorationTheme(),
              colorScheme: ColorScheme.fromSwatch()
                  .copyWith(secondary: Color(0xFF4A48FE)),
              appBarTheme: buildAppBarTheme(),
              fontFamily: 'OpenSans',
            ),
            home: Scaffold(
              backgroundColor: Colors.transparent,
              body: SplashScreen(),
            ),
          ),
        );
      },
    ),);
  }
}

AppBarTheme buildAppBarTheme() {
  return const AppBarTheme(
    foregroundColor: Color(0xffffffff),
    backgroundColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    centerTitle: true,
    elevation: 0,
  );
}

InputDecorationTheme buildInputDecorationTheme() {
  return InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: Color(0xFFA2A2A2)
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color:  Color(0xFFA2A2A2)
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red),
    ),
  );
}
