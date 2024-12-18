import 'package:flutter/material.dart';

class StaticData {
  static final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
  GlobalKey<ScaffoldMessengerState>();

  static final accounts = {
    1: {
      "name": 'Naveed Tejani/Naushaba Rajput',
      "number": "PK23HABB000123455671256",
      "branch": "Gizri Sultan Branch",
    },
    2: {
      "name": "Ahmed Abbas/Naveed Tejani",
      "number": "PK23MEZN000123455671256",
      "branch": "P.E.C.H.S. Branch",
    },
    3: {
      "name": "Naveed Tejani",
      "number": "PK23MEZN000123455671256",
      "branch": "DHA Phase V Branch",
    },
    4: {
      "name": "Naveed Tejani",
      "number": "PK23MEZN000123455671256",
      "branch": "Tipu Sultan Branch",
    }
  };
}
