import 'package:shared_preferences/shared_preferences.dart';

class CashHelper {
  static SharedPreferences? sharedPreferences;

  static CashHelper get() => CashHelper();

  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  Future saveData({required String key, required dynamic value}) async {
    if (value is String) {
      return await sharedPreferences!.setString(key, value);
    }
    if (value is bool) {
      return await sharedPreferences!.setBool(key, value);
    }
    if (value is int) {
      return await sharedPreferences!.setInt(key, value);
    }
    return await sharedPreferences!.setDouble(key, value);
  }

  dynamic getData(String key) {
    return sharedPreferences!.get(key);
  }

  Future removeData({required String key}) async {
    return await sharedPreferences!.remove(key);
  }
}
