import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lucky_draw/models/lottery_settings.dart';

class SettingsService extends ChangeNotifier {
  static const String _settingsKey = 'lottery_settings';
  static const String _passwordKey = 'admin_password';
  static const String _defaultPassword = '123456';

  LotterySettings _settings = LotterySettings.defaultSettings();
  bool _isInitialized = false;

  LotterySettings get settings => _settings;
  bool get isInitialized => _isInitialized;

  SettingsService() {
    _loadSettings();
  }

  // 加载设置
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsString = prefs.getString(_settingsKey);
      
      if (settingsString != null) {
        final settingsJson = jsonDecode(settingsString);
        _settings = LotterySettings.fromJson(settingsJson);
      }
    } catch (e) {
      debugPrint('Error loading settings: $e');
      _settings = LotterySettings.defaultSettings();
    }
    
    _isInitialized = true;
    notifyListeners();
  }

  // 保存设置
  Future<void> saveSettings(LotterySettings newSettings) async {
    try {
      _settings = newSettings;
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = jsonEncode(_settings.toJson());
      await prefs.setString(_settingsKey, settingsJson);
      notifyListeners();
    } catch (e) {
      debugPrint('Error saving settings: $e');
    }
  }

  // 验证密码
  Future<bool> validatePassword(String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedPassword = prefs.getString(_passwordKey) ?? _defaultPassword;
      return password == storedPassword;
    } catch (e) {
      debugPrint('Error validating password: $e');
      return password == _defaultPassword;
    }
  }

  // 更改密码
  Future<void> changePassword(String newPassword) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_passwordKey, newPassword);
    } catch (e) {
      debugPrint('Error changing password: $e');
    }
  }

  // 重置为默认设置
  Future<void> resetToDefault() async {
    await saveSettings(LotterySettings.defaultSettings());
  }

  // 更新单个概率设置
  Future<void> updateProbability(int position, int number, int probability) async {
    final newSettings = _settings.setProbability(position, number, probability);
    await saveSettings(newSettings);
  }
}