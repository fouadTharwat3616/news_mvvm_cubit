import 'package:flutter/cupertino.dart';

class settingsProvider with ChangeNotifier{
  String languageCode='en';

  void changeLanguage(String selectedLang)
  {
    if(languageCode==selectedLang)
      {
        return;
      }
    languageCode = selectedLang;
    notifyListeners();
  }
}