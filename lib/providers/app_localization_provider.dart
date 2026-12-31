import 'package:flutter/widgets.dart';

class AppLocalizationProvider extends ChangeNotifier {
  String defaultAppLanguage = 'en';

  void changeAppLanguage(String language) {
    if (defaultAppLanguage == language) {
      return;
    }
    defaultAppLanguage = language;
    notifyListeners();
  }
}
