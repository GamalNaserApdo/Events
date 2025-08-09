import 'package:easy_localization/easy_localization.dart';
import 'package:eventapp/l10n/app_localizations.dart';
import 'package:eventapp/ui/home/taps/favorite/favorite_tap.dart';
import 'package:eventapp/ui/home/taps/home/home_tap.dart';
import 'package:eventapp/ui/home/taps/map/map_tap.dart';
import 'package:eventapp/ui/home/taps/profile/profile_tap.dart';
import 'package:eventapp/utils/app_assets.dart';
import 'package:eventapp/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 1;

  List<Widget> taps = [HomeTap(), MapTap(), FavoriteTap(), ProfileTap()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // p3d ma3mlt wrap le le bottomnavbar pe theme we nafzt kol  el kalam ele ta7t da lazem lazem lazem troo7 3la el theme
      // el 5as pe el appp we tokolo el primary color fe el dark 3amle ezay we fe el light 3amel ezay
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        color: Theme.of(context).primaryColor,
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex = index;
            setState(() {});
          },
          items: [
            builtBottomNavigationBarItem(
              iconNameSelected: AppAssets.iconHomeSelected,
              iconNameUnSelected: AppAssets.iconHomeUnSelected,
              currentIndex: 0,
              // label: "Home",
              label: AppLocalizations.of(context)!.home,
            ),
            builtBottomNavigationBarItem(
              iconNameSelected: AppAssets.iconMapSelected,
              iconNameUnSelected: AppAssets.iconMapUnSelectde,
              currentIndex: 1,
              label: AppLocalizations.of(context)!.map,
            ),

            builtBottomNavigationBarItem(
              iconNameSelected: AppAssets.iconFav,
              iconNameUnSelected: AppAssets.iconFavUnSelected,
              currentIndex: 2,
              label: AppLocalizations.of(context)!.favorite,
            ),
            builtBottomNavigationBarItem(
              iconNameSelected: AppAssets.iconPrfileSelected,
              iconNameUnSelected: AppAssets.iconProfileUnSelcted,
              currentIndex: 3,
              label: AppLocalizations.of(context)!.profile,
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // do the action if i preesed here
        },
        child: Icon(Icons.add, color: AppColors.whiteColor),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,

      // body bna2a 7t3rad pna2a 3la el press user will make it on navbar
      // 3ashan hwa kda 7y8er el index ele fe el selcted index we pna2a 3;eh ana 73mel
      // tap[selcetdindex]
      // ana leh 7atet de  taps[selectedIndex]  3ashan el body pykpel meny widget we el ele ana katpo pyrga3 widget
      body: taps[selectedIndex],
    );
  }

  BottomNavigationBarItem builtBottomNavigationBarItem({
    required String iconNameSelected,
    required String iconNameUnSelected,
    required String label,
    required currentIndex,
  }) {
    if (selectedIndex == currentIndex) {
      return BottomNavigationBarItem(
        icon: Image.asset(iconNameSelected),
        label: label,
      );
    } else {
      return BottomNavigationBarItem(
        icon: Image.asset(iconNameUnSelected),
        label: label,
      );
    }
  }
}









/**
 * 1- 
 *   bottomNavigationBar: Theme(
        data: Theme.of(
          context,
        ).copyWith(canvasColor: Theme.of(context).primaryColor),
        child:
         BottomNavigationBar(
          // el tareka de hya el sapta el ptleney a3mel background ll bottom navigation bar
          // 7shta8el pe tareka tanya we hya ele ptmshy m3a el app el leh 2theme dark and light
          // type: BottomNavigationBarType.fixed,
          // backgroundColor: AppColors.primarylight,
          items: [
            builtBottomNavigationBarItem(
              iconName: AppAssets.iconHome,
              // label: "Home",
              label: AppLocalizations.of(context)!.home,
            ),
            builtBottomNavigationBarItem(
              iconName: AppAssets.iconMap,
              // label: "Map",
              label: AppLocalizations.of(context)!.map,
            ),

            builtBottomNavigationBarItem(
              iconName: AppAssets.iconFav,
              // label: "Favorite",
              label: AppLocalizations.of(context)!.favorite,
            ),
            builtBottomNavigationBarItem(
              iconName: AppAssets.iconProfile,
              // label: "Prfile",
              label: AppLocalizations.of(context)!.profile,
            ),
          ],
        ),
      ),
 */



/**
 * 
 */


/**2-
 *   bottomNavigationBar: BottomNavigationBar(
       type: BottomNavigationBarType.fixed,
       backgroundColor: AppColors.primarylight,
       items: [
         builtBottomNavigationBarItem(
           iconName: AppAssets.iconHome,
           // label: "Home",
           label: AppLocalizations.of(context)!.home,
         ),
         builtBottomNavigationBarItem(
           iconName: AppAssets.iconMap,
           // label: "Map",
           label: AppLocalizations.of(context)!.map,
         ),
      
         builtBottomNavigationBarItem(
           iconName: AppAssets.iconFav,
           // label: "Favorite",
           label: AppLocalizations.of(context)!.favorite,
         ),
         builtBottomNavigationBarItem(
           iconName: AppAssets.iconProfile,
           // label: "Prfile",
           label: AppLocalizations.of(context)!.profile,
         ),
       ],
              ),
 */