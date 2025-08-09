import 'package:eventapp/l10n/app_localizations.dart';
import 'package:eventapp/provider/AppThemeProvider.dart';
import 'package:eventapp/provider/language_provider.dart';
import 'package:eventapp/ui/home/taps/profile/language/language_bottom_sheet.dart';
import 'package:eventapp/ui/home/taps/profile/theme/theme_bottom_sheet.dart';
import 'package:eventapp/utils/app_assets.dart';
import 'package:eventapp/utils/app_colors.dart';
import 'package:eventapp/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTap extends StatefulWidget {
  const ProfileTap({super.key});

  @override
  State<ProfileTap> createState() => _ProfileTapState();
}

class _ProfileTapState extends State<ProfileTap> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeprovider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primarylight,
        toolbarHeight: height * 0.20,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60)),
        ),
        title: Row(
          children: [
            Expanded(child: Image.asset(AppAssets.rooteImage)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Gamal Naser", style: AppStyles.bold24White),
                  SizedBox(height: height * 0.02),
                  Text(
                    "GamalApdelnaser123@gmail\n.com",
                    style: AppStyles.bold14White,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // theme.of(context)  // kda ana da5lat gwa el theme pta3 el applicataion  (.) de ptgeplk kol ele fe el theme (kol ele fe class)
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.language,
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primarylight, width: 2),
              ),
              child: InkWell(
                onTap: () {
                  showLanguageBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        languageProvider.appLanguage == "en"
                            ? AppLocalizations.of(context)!.english
                            : AppLocalizations.of(context)!.arabic,
                        // AppLocalizations.of(context)!.arabic,
                        style: AppStyles.bold20primary,
                      ),
                    ),
                    // Spacer(),
                    Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.primarylight,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: height * 0.02),

            Text(
              AppLocalizations.of(context)!.theme,
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primarylight, width: 2),
              ),
              child: InkWell(
                onTap: () {
                  showThemeBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      // text da ele py3rd el kelma ele ptshofha fe el contianer al matod5ol 3la el profie tap
                      child: Text(
                        themeProvider.isDarkMode()
                            ? AppLocalizations.of(context)!.dark
                            : AppLocalizations.of(context)!.light,
                        style: AppStyles.bold20primary,
                      ),
                    ),
                    // Spacer(),
                    Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.primarylight,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),

            Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.02,
                  horizontal: width * 0.04,
                ),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  Icon(
                    Icons.logout,
                    size: width * 0.06,
                    color: AppColors.whiteBigColor,
                  ),
                  SizedBox(width: width * 0.02),
                  Text(
                    AppLocalizations.of(context)!.logout,
                    style: AppStyles.regular20White,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
      // awl maget asta5em el method de gaptly el 2 paramter dool 3ashan hma required
      // 7tl3 fe anyhy widget    // law 3aez el context w ana wakef pra el build a3el arguemnt BuildContext  aw te7wel le stateful
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
      // awl maget asta5em el method de gaptly el 2 paramter dool 3ashan hma required
      // 7tl3 fe anyhy widget    // law 3aez el context w ana wakef pra el build a3el arguemnt BuildContext  aw te7wel le stateful
      context: context,
      builder: (context) => ThemeBottomSheet(),
    );
  }
}
