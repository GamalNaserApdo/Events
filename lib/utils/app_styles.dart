import 'package:eventapp/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyles {
  static TextStyle bold16White = GoogleFonts.cairo(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold16Black = GoogleFonts.cairo(
    color: Colors.black,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold24Black = GoogleFonts.cairo(
    color: AppColors.blackColor,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold24White = GoogleFonts.cairo(
    color: AppColors.whiteColor,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold24Primary = GoogleFonts.cairo(
    color: AppColors.primarylight,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold14black = GoogleFonts.cairo(
    color: AppColors.blackColor,
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold14White = GoogleFonts.cairo(
    color: AppColors.whiteColor,
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold20primary = GoogleFonts.cairo(
    color: AppColors.primarylight,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold20Black = GoogleFonts.cairo(
    color: AppColors.blackColor,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold20White = GoogleFonts.cairo(
    color: AppColors.whiteColor,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle regular20White = GoogleFonts.cairo(
    color: AppColors.whiteColor,
    fontSize: 20,
    fontWeight: FontWeight.normal,
  );

  static TextStyle ownByContainer = GoogleFonts.cairo(
    color: AppColors.blackColor,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    backgroundColor: AppColors.primarylight,
  );
}
