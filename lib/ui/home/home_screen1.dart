import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:eventapp/utils/app_assets.dart';
import 'package:eventapp/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen1 extends StatefulWidget {
  HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int selectedIndex = 0;

  List<IconData> SelectedIcons = [
    Icons.home,
    Icons.map,
    Icons.favorite,
    Icons.person_add_alt_1,
  ];

  List<IconData> unSelectedIcons = [
    Icons.home_outlined,
    Icons.map_outlined,
    Icons.favorite_outline,
    Icons.person_add,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        //params
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        // ele maktop da hwa ana 3andy 2 list fook fa 73red el 3naser ele fe anhy  ? wlahy 3la 7asep
        // 1- 3mlt list . generatepe 3dd el icon ele 3andy
        icons: List.generate(
          SelectedIcons.length, // el rakm ele 3aezo yt3mel fe el list
          (index) =>
              index ==
                  selectedIndex // el goz2 el tany men le method pta3t genrate hya 7t3mel eeh pe el iindex ?
              ? SelectedIcons[index] // kkolt law index == slectedidnex 73red el icon el 5asah pe el index
              : unSelectedIcons[index],
        ),
        activeColor: AppColors.whiteColor,
        // inactiveColor: AppColors.whiteBigColor,
        activeIndex: selectedIndex,
        gapLocation: GapLocation.end, // el notch 3aezha tt3mel feen
        notchSmoothness: NotchSmoothness
            .defaultEdge, // law paset 3la el packege 7tshiof notshes pe ashkal mo5talefa(py8er fe el 7afa)
        onTap: (index) {
          setState(() => selectedIndex = index);
        },
        //other params
      ),
    );
  }
}
