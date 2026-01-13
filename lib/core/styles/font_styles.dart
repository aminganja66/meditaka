import 'package:flutter/material.dart';

class AppFontStyles {
  static const String ptSerif = 'PTSerif';
  static const String ptSans = 'PTSans';

  //PT Serif
  static TextStyle boldPtSerifTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSerif,
        fontWeight: FontWeight.w700,
        fontSize: fontSize,
        color: color,
      );

  static TextStyle italicPtSerifTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSerif,
        fontStyle: FontStyle.italic,
        fontSize: fontSize,
        color: color,
      );

  static TextStyle regularPtSerifTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSerif,
        fontWeight: FontWeight.normal,
        fontSize: fontSize,
        color: color,
      );

  // PT Sans
  static TextStyle regularPtSansTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSans,
        fontWeight: FontWeight.normal,
        fontSize: fontSize,
        color: color,
      );

  static TextStyle boldPtSansTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSans,
        fontWeight: FontWeight.w700,
        fontSize: fontSize,
        color: color,
      );

  static TextStyle italicPtSansTextStyle({double? fontSize, Color? color}) =>
      TextStyle(
        fontFamily: ptSans,
        fontStyle: FontStyle.italic,
        fontSize: fontSize,
        color: color,
      );
}
