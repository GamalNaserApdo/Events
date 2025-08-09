import 'package:easy_localization/easy_localization.dart';
import 'package:eventapp/l10n/app_localizations.dart';
import 'package:eventapp/provider/AppThemeProvider.dart';
import 'package:eventapp/provider/language_provider.dart';
import 'package:eventapp/ui/home/home_screen.dart';
import 'package:eventapp/ui/home/home_screen1.dart';
import 'package:eventapp/ui/home/taps/profile/profile_tap.dart';
import 'package:eventapp/utils/app_routes.dart';
import 'package:eventapp/utils/app_them.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // el  line da dayman pa7to fe el main 3asahn apka motaked en kol 7aga et33mlha intilaized kapel el ruun app  aslan payen men esmo  esmo ensure intlaized
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar'), Locale('es')],
      path:
          'assets/translations/', // <-- change the path of the translation files
      fallbackLocale: Locale(
        'ar',
      ), // defult law ana mesh 7atet ay language tanya
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
          ChangeNotifierProvider(create: (context) => AppThemeprovider()),
        ],

        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themenProvider = Provider.of<AppThemeprovider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.profileTapName: (context) => ProfileTap(),
        AppRoutes.homeRouteName1: (context) => HomeScreen1(),
      },

      // 3 lines dool 5asen pe el localiaztion without easy localization packege

      // locale: Locale("en"),  de kant kda lma ana knont msaptha delwakty ana 3aez agepha men el provider

      // hwa da el gay men el provider pna2a 3la el user
      locale: Locale(languageProvider.appLanguage),

      // these lines came from step 7 in internlaization docs this is own by config of localization
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

      // ana hena pa3rfo paklo en el app fe el light 7egep el theme menene we fe el dark 7ygeep el theme menen
      theme: AppTheme.LightTheme,
      darkTheme: AppTheme.darkTheme,

      // hena pakolo ana 7alyan 3aezo aeeh  dark wla whight law ma3mlthash 7ya5dha men el system
      // themeMode: ThemeMode.light,    kapl ma3mle el provdier kont msptha
      themeMode: themenProvider.appTheme,

      //  own by easy localaztion packege
      // localizationsDelegates: context
      //     .localizationDelegates, // pygeply el localiztion delegatae aw takrepan el direction men el context ele hwa fe el packege enta 3aref el tareka el klha kna mngepha menene
      // supportedLocales: context.supportedLocales, // nafs el kalam ele fook
      // locale: context.locale,
    );
  }
}
