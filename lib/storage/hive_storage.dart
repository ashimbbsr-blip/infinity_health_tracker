import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';
import '../models/food_item.dart';
import '../models/meal_entry.dart';
import '../core/constants/app_constants.dart';

class HiveStorage {
  static Future<void> init() async {
    await Hive.initFlutter();
    _registerAdapters();
    await _openBoxes();
  }

  static void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(UserProfileAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(FoodItemAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(MealEntryAdapter());
  }

  static Future<void> _openBoxes() async {
    await Future.wait([
      Hive.openBox(AppConstants.hiveUserBox),
      Hive.openBox<MealEntry>(AppConstants.hiveMealsBox),
      Hive.openBox<FoodItem>(AppConstants.hiveFoodCacheBox),
      Hive.openBox(AppConstants.hiveSettingsBox),
      Hive.openBox(AppConstants.hiveDailyLogsBox),
    ]);
  }

  // User Profile
  static Box get userBox => Hive.box(AppConstants.hiveUserBox);
  static Box<MealEntry> get mealsBox => Hive.box<MealEntry>(AppConstants.hiveMealsBox);
  static Box<FoodItem> get foodCacheBox => Hive.box<FoodItem>(AppConstants.hiveFoodCacheBox);
  static Box get settingsBox => Hive.box(AppConstants.hiveSettingsBox);
  static Box get dailyLogsBox => Hive.box(AppConstants.hiveDailyLogsBox);

  static UserProfile? getUserProfile() {
    final data = userBox.get(AppConstants.keyUserProfile);
    if (data is UserProfile) return data;
    return null;
  }

  static Future<void> saveUserProfile(UserProfile profile) async {
    await userBox.put(AppConstants.keyUserProfile, profile);
  }

  static bool get isOnboardingDone =>
      settingsBox.get(AppConstants.keyOnboardingDone, defaultValue: false) as bool;

  static Future<void> setOnboardingDone() async {
    await settingsBox.put(AppConstants.keyOnboardingDone, true);
  }

  static String get themeMode =>
      settingsBox.get(AppConstants.keyThemeMode, defaultValue: 'system') as String;

  static Future<void> saveThemeMode(String mode) async {
    await settingsBox.put(AppConstants.keyThemeMode, mode);
  }

  static String get language =>
      settingsBox.get(AppConstants.keyLanguage, defaultValue: 'en') as String;

  static Future<void> saveLanguage(String lang) async {
    await settingsBox.put(AppConstants.keyLanguage, lang);
  }

  static List<MealEntry> getMealsForDate(String dateKey) {
    return mealsBox.values.where((m) => m.dateKey == dateKey).toList()
      ..sort((a, b) => a.loggedAt.compareTo(b.loggedAt));
  }

  static Future<void> addMealEntry(MealEntry entry) async {
    await mealsBox.put(entry.id, entry);
  }

  static Future<void> deleteMealEntry(String id) async {
    await mealsBox.delete(id);
  }

  static Future<void> updateMealEntry(MealEntry entry) async {
    await mealsBox.put(entry.id, entry);
  }

  static Future<void> cacheFoodItem(FoodItem food) async {
    if (foodCacheBox.length >= AppConstants.maxCachedFoods) {
      final firstKey = foodCacheBox.keys.first;
      await foodCacheBox.delete(firstKey);
    }
    await foodCacheBox.put(food.id, food);
  }

  static List<FoodItem> getCachedFoods() {
    return foodCacheBox.values.toList();
  }

  static Future<void> clearCache() async {
    await foodCacheBox.clear();
  }

  static Future<void> resetAllData() async {
    await userBox.clear();
    await mealsBox.clear();
    await foodCacheBox.clear();
    await settingsBox.clear();
    await dailyLogsBox.clear();
  }
}
