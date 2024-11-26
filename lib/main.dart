import 'package:digital_cheque_platform/screen/splash.dart';
import 'package:digital_cheque_platform/utils/static_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
    );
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
        color: Color(0xFF4A48FE)
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color:  Color(0xFF4A48FE)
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
