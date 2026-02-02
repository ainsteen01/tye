import 'package:shared_preferences/shared_preferences.dart';
import 'package:tye/utils.dart';

class SharedData{
  late final SharedPreferences prefs;

  Future<void> initializeSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }


  Future<void> setLoginFlag(value, mobNum) async {
    await prefs.setBool(LOGGED_IN_STATUS, value);
    prefs.setString(LOGGED_IN_MOB, mobNum);
  }

  Future<bool?> getLoginFlagStatus() async {
    final SharedPreferences  prefs = await SharedPreferences.getInstance();
    return prefs.getBool(LOGGED_IN_STATUS);
  }

  Future<String?> getLoggedInNum() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(LOGGED_IN_MOB);
  }

}