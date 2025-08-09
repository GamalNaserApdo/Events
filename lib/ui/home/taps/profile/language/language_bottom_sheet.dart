import 'package:eventapp/l10n/app_localizations.dart';
import 'package:eventapp/provider/language_provider.dart';
import 'package:eventapp/utils/app_colors.dart';
import 'package:eventapp/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    //<AppLanguageProvider> de esmha templete paramter men no3 appLangaugProvider
    var langauageProvider = Provider.of<AppLanguageProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              langauageProvider.changeLanguage("en");
            },
            // kol el ta7t da 3ashan a3red 3lamat el sa7 we alown ele el user e5taro
            child: langauageProvider.appLanguage == "en"
                ? getSelectedLanguageItem(
                    textLanguage: AppLocalizations.of(context)!.english,
                  )
                : getUnSelectedLanguageItem(
                    textLanguage: AppLocalizations.of(context)!.english,
                  ),
          ),
          SizedBox(height: height * 0.02),
          InkWell(
            onTap: () {
              langauageProvider.changeLanguage("ar");
            },
            child: langauageProvider.appLanguage == "ar"
                ? getSelectedLanguageItem(
                    textLanguage: AppLocalizations.of(context)!.arabic,
                  )
                : getUnSelectedLanguageItem(
                    textLanguage: AppLocalizations.of(context)!.arabic,
                  ),
          ),
        ],
      ),
    );
  }
}



// 2 widget wa7da ptrga3 row 3ashan teshof el manzaer ele fe el bottom sheer ele hwa el kelm lwnha promay we gmpha 3lamt sa7 
// we el tanya 3asha ykkon text pas

Widget getSelectedLanguageItem({required String textLanguage}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(textLanguage, style: AppStyles.bold20primary),
      Icon(Icons.check, color: AppColors.primarylight),
    ],
  );
}

Widget getUnSelectedLanguageItem({required String textLanguage}) {
  return Text(textLanguage, style: AppStyles.bold20Black);
}
