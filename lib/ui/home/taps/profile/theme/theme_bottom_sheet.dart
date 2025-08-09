import 'package:eventapp/l10n/app_localizations.dart';
import 'package:eventapp/provider/AppThemeProvider.dart';
import 'package:eventapp/utils/app_colors.dart';
import 'package:eventapp/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    //<AppLanguageProvider> de esmha templete paramter men no3 appLangaugProvider
    var themeProvider = Provider.of<AppThemeprovider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // el goz2 el 5as pe el dark
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.dark);
            },
            // kol el ta7t da 3ashan a3red 3lamat el sa7 we alown ele el user e5taro
            child: themeProvider.isDarkMode()
                ? getSelectedLThemeItem(
                    textTheme: AppLocalizations.of(context)!.dark,
                  )
                : getUnSelectedThemeItem(
                    textTheme: AppLocalizations.of(context)!.dark,
                  ),
          ),
          SizedBox(height: height * 0.02),
          // el goz2 el 5as pe el light
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.light);
            },
            child: !(themeProvider.isDarkMode())
                ? getSelectedLThemeItem(
                    textTheme: AppLocalizations.of(context)!.light,
                  )
                : getUnSelectedThemeItem(
                    textTheme: AppLocalizations.of(context)!.light,
                  ),
          ),
        ],
      ),
    );
  }
}

// 2 widget wa7da ptrga3 row 3ashan teshof el manzaer ele fe el bottom sheer ele hwa el kelm lwnha promay we gmpha 3lamt sa7
// we el tanya 3asha ykkon text pas

Widget getSelectedLThemeItem({required String textTheme}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(textTheme, style: AppStyles.bold20primary),
      Icon(Icons.check, color: AppColors.primarylight),
    ],
  );
}

Widget getUnSelectedThemeItem({required String textTheme}) {
  return Text(textTheme, style: AppStyles.bold20Black);
}
