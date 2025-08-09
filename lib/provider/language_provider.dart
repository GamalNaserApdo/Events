import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  // data  lma tt8er ptaser fe akter men makan hya => your langage choose
  String appLanguage = "en";

  // function ele 7t8er el data de
  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    } else {
      appLanguage = newLanguage;
      // lazem hena p2a te3mel call le el function notifyListner 3ashan yp3at notifcation
      // we y3ref kol ele pystma3 3la el listner da en
      // el data ele hena et8ert fa roo7 shoof 7t3mel eeh
      notifyListeners();
    }
  }
}





/**
 *  1- make class and make it inhert form changeNotifer
 *  2- pa7ot fe el class 7agetn el data ele lma tt8er teaser fe akter men makan we el fucnion ele ptaser fe el data de 
 *  3- tefker fe el widgets el 7tt8er p2a teshsofha men  3ashan a3mel lha wrap pe changenotigerProvider 
 *          fe el 8alep pa3mel da fe el myApp 
 *  4- pt3mel object 3ashan te3raf tetssa5em el provider we tewsel le el feeeh aslan da el hadf 
 *  5- fekrt enk tee3mel object men el provider we tesa5demo fe widget kda el widget de 7ywslha notfication me el provider
 */