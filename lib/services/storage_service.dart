import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waktu_kita/utils/constants.dart';
import '../models/user_model.dart';

class StorageService {
  static late SharedPreferences _prefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // User data
  static Future<void> saveUser(UserModel user) async {
    await _prefs.setString(Constants.userKey, json.encode(user.toJson()));
  }

  static UserModel? getUser() {
    final userJson = _prefs.getString(Constants.userKey);
    if (userJson != null) {
      return UserModel.fromJson(json.decode(userJson));
    }
    return null;
  }

  static Future<void> removeUser() async {
    await _prefs.remove(Constants.userKey);
  }

  // Login status
  static Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(Constants.isLoggedInKey, value);
  }

  static bool isLoggedIn() {
    return _prefs.getBool(Constants.isLoggedInKey) ?? false;
  }

  // Theme
  static Future<void> setThemeMode(bool isDark) async {
    await _prefs.setBool(Constants.themeKey, isDark);
  }

  static bool isDarkMode() {
    return _prefs.getBool(Constants.themeKey) ?? false;
  }

  // Language
  static Future<void> setLanguage(String language) async {
    await _prefs.setString(Constants.languageKey, language);
  }

  static String getLanguage() {
    return _prefs.getString(Constants.languageKey) ?? 'id';
  }

  // Favorites
  static Future<void> saveFavoriteNews(String newsUrl) async {
    final favorites = getFavoriteNews();
    if (!favorites.contains(newsUrl)) {
      favorites.add(newsUrl);
      await _prefs.setStringList('favorite_news', favorites);
    }
  }

  static Future<void> removeFavoriteNews(String newsUrl) async {
    final favorites = getFavoriteNews();
    favorites.remove(newsUrl);
    await _prefs.setStringList('favorite_news', favorites);
  }

  static List<String> getFavoriteNews() {
    return _prefs.getStringList('favorite_news') ?? [];
  }

  static bool isNewsFavorite(String newsUrl) {
    return getFavoriteNews().contains(newsUrl);
  }

  // News cache
  static Future<void> cacheNews(String category, List<Map<String, dynamic>> news) async {
    await _prefs.setString('cached_$category', json.encode(news));
    await _prefs.setString('cache_time_$category', DateTime.now().toIso8601String());
  }

  static List<Map<String, dynamic>> getCachedNews(String category) {
    final cachedData = _prefs.getString('cached_$category');
    if (cachedData != null) {
      final List<dynamic> list = json.decode(cachedData);
      return list.map((item) => Map<String, dynamic>.from(item)).toList();
    }
    return [];
  }

  static DateTime? getCacheTime(String category) {
    final timeString = _prefs.getString('cache_time_$category');
    if (timeString != null) {
      return DateTime.parse(timeString);
    }
    return null;
  }

  static bool isCacheValid(String category, {Duration maxAge = const Duration(hours: 1)}) {
    final cacheTime = getCacheTime(category);
    if (cacheTime == null) return false;
    return DateTime.now().difference(cacheTime) < maxAge;
  }

  // Clear all data
  static Future<void> clearAll() async {
    await _prefs.clear();
  }

  // Clear cache only
  static Future<void> clearCache() async {
    for (final category in Constants.categories) {
      await _prefs.remove('cached_$category');
      await _prefs.remove('cache_time_$category');
    }
  }
}