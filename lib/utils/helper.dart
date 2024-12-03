import 'package:digital_cheque_platform/utils/size_config.dart';
import 'package:digital_cheque_platform/utils/styles.dart';
import 'package:flutter/material.dart';

class Helper {

  static buildAppBar(BuildContext context, String? title,
      Widget? leadingWidget, List<Widget>? actions) {
    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      leading: leadingWidget ?? Container(),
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
