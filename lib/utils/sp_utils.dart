import 'package:shared_preferences/shared_preferences.dart';

import 'log_util.dart';

/// sp_utils 工具类
class SpUtils {
  static const String _uuid = "sp_uuid";
  static const String _userName = "sp_user_name";
  static const String _userID = "sp_user_id";

  /// 设置 uuid
  static Future<void> setUuid(String value) async {
    LogI(_uuid, value);
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_uuid, value);
  }

  static Future<String> getUuid() async {
    final prefs = await SharedPreferences.getInstance();
    String value = prefs.getString(_uuid) ?? '';
    return value;
  }

  /// 设置用户名
  static Future<void> setUserName(String value) async {
    LogI(_userName, value);
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_userName, value);
  }

  static Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    String value = prefs.getString(_userName) ?? '';
    return value;
  }

  /// 设置用户ID
  static Future<void> setUserID(int value) async {
    LogI(_userID, value.toString());
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_userID, value);
  }

  static Future<int> getUserID() async {
    final prefs = await SharedPreferences.getInstance();
    int valueID = prefs.getInt(_userID) ?? -1;
    return valueID;
  }

  /// 设置数据公共接口
  static Future<void> set(String key, String value) async {
    LogI(key, value);
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
  }

  static Future<String> get(String key) async {
    final prefs = await SharedPreferences.getInstance();
    String value = prefs.getString(key) ?? '';
    return value;
  }

  /// 清除所有数据
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }
}
