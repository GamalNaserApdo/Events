import 'package:eventapp/utils/app_colors.dart';
import 'package:eventapp/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData LightTheme = ThemeData(
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primarylight,
      //stadiu shaph el circular avatar we zay kma el Rounded Rectangle Border ele feha borderreadius p7ddo we kman el side p7ddo
      shape: StadiumBorder(
        side: BorderSide(width: 5, color: AppColors.whiteBigColor),
      ),
    ),

    // el tareka el 3 le 3ml background color le el nav bar fe el 2 mode
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.transparentColor,
      // da 3mlto 3ashan lma asta5mt el bottomNavbar 3ashan el (notch) laket elevation shaklo mehs 3agpny
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.whiteColor,
      showUnselectedLabels: false,
      unselectedLabelStyle: AppStyles.bold14White,
      selectedLabelStyle: AppStyles.bold14White,
    ),

    primaryColor: AppColors.primarylight,

    scaffoldBackgroundColor: AppColors.whiteBigColor,
    // el text law kan el theme white
    textTheme: TextTheme(headlineLarge: AppStyles.bold20Black),

    // bottomSheetTheme: BottomSheetThemeData(
    //   backgroundColor: AppColors.blackColor,
    // ),
  );

  static final ThemeData darkTheme = ThemeData(
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryDark,
      //stadiu shaph el circular avatar we zay kma el Rounded Rectangle Border ele feha borderreadius p7ddo we kman el side p7ddo
      shape: StadiumBorder(
        side: BorderSide(width: 5, color: AppColors.whiteBigColor),
      ),
    ),

    // el tareka el 3 le 3ml background color le el nav bar fe el 2 mode
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.primaryDark,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.whiteColor,
      showUnselectedLabels: false,
      unselectedLabelStyle: AppStyles.bold14White,
      selectedLabelStyle: AppStyles.bold14White,
    ),

    primaryColor: AppColors.primarylight,

    scaffoldBackgroundColor: AppColors.primaryDark,

    // el text law kan el theme dark
    textTheme: TextTheme(headlineLarge: AppStyles.bold20White),

    // bottomSheetTheme: BottomSheetThemeData(
    //   backgroundColor: AppColors.whiteColor,
    // ),
  );
}
