import 'package:flutter/material.dart';

class Helper {

  static buildAppBar(BuildContext context, String? title,
      Function()? onBack, List<Widget>? actions) {
    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      leading: IconButton(
        icon: Icon(
          Icons.chevron_left,
          color: Colors.black,
          size: 35,
        ),
        onPressed: () {
          onBack!();
        },
      ),
      title: title != null
          ? Text(
              title,
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.normal,
                  fontSize: 19.0),
            )
          : null,
      actions: actions ?? [],
    );
  }
}
