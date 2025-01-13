import 'package:flutter/material.dart';

class StaticData {
  static final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
  GlobalKey<ScaffoldMessengerState>();

  static final banksUtils = {
    000:{
      "name": "HBL",
      "asset": "assets/icons/meezan.png",
      "width": 90,
      "height": 50
    },
    123:{
      "name": "Bank Alfalah",
      "asset": "assets/icons/BAF.png",
      "width": 125,
      "height": 60
    }
  };
  static final accounts = {
    1: {
      "name": 'Asim Khan',
      "number": "PK23MEZN000123455671256",
      "branch": "Clifton Branch",
    },
    2: {
      "name": "Asim Khan/Shabana Khan",
      "number": "PK23MEZN000123455673498",
      "branch": "P.E.C.H.S. Branch",
    },

    // 3: {
    //   "name": "Naveed Tejani",
    //   "number": "PK23MEZN000123455671256",
    //   "branch": "DHA Phase V Branch",
    // },
    // 4: {
    //   "name": "Naveed Tejani",
    //   "number": "PK23MEZN000123455671256",
    //   "branch": "Tipu Sultan Branch",
    // }
  };
}
