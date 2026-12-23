import 'package:shared_preferences/shared_preferences.dart';

enum SortMode { name, stock }

class AppPreferences {
  AppPreferences._();

  static final AppPreferences instance = AppPreferences._();

  static const _loginSessionKey = 'is_logged_in';

  static const _lowStockOnlyKey = 'low_stock_only';

  static const _sortModeKey = 'sort_mode';

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  Future<bool> isLoggedIn() async {
    return await _preferences.getBool(_loginSessionKey) ?? false;
  }

  Future<void> saveSession() async {
    await _preferences.setBool(_loginSessionKey, true);
  }

  Future<void> clearSession() async {
    await _preferences.remove(_loginSessionKey);
  }

  Future<bool> getLowStockOnly() async {
    return await _preferences.getBool(_lowStockOnlyKey) ?? false;
  }

  Future<void> setLowStockOnly(bool value) async {
    await _preferences.setBool(_lowStockOnlyKey, value);
  }

  Future<SortMode> getSortMode() async {
    final value = await _preferences.getString(_sortModeKey);
    return value == SortMode.stock.name ? SortMode.stock : SortMode.name;
  }

  Future<void> setSortMode(SortMode value) async {
    await _preferences.setString(_sortModeKey, value.name);
  }
}
