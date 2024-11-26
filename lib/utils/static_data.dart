import 'package:flutter/material.dart';

class StaticData {
  static final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
  GlobalKey<ScaffoldMessengerState>();



  static final List<IconData> availableIcons = [
    Icons.star,
    Icons.favorite,
    Icons.heart_broken,
    Icons.balance,
    Icons.snowboarding,
    Icons.pedal_bike,
    Icons.timelapse_rounded,
    Icons.people,
    Icons.pedal_bike,
    Icons.sports_gymnastics,
    Icons.work
  ];

  static final drinkTypes = {
    1: {
      "day": "WATER",
      "image": "glass1.png",
      "backgroundColor": Colors.lightBlueAccent[100]
    },
    4: {
      "day": "GREEN TEA",
      "image": "green-tea.png",
      "backgroundColor": Colors.lightGreen[100]
    },
    3: {
      "day": "COFFEE",
      "image": "espresso.png",
      "backgroundColor": Color(0xFFEEE1DD)
    },
    2: {
      "day": "JUICE",
      "image": "orange-juice.png",
      "backgroundColor": Colors.orangeAccent[100]
    },
    6: {
      "day": "SMOOTHIE",
      "image": "smoothie.png",
      "backgroundColor": Color(0xFFEEE1DD)
    },
    5: {
      "day": "SODA",
      "image": "cola.png",
      "backgroundColor": Color(0xFFEEE1DD)
    }
  };
}
