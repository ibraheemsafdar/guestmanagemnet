//services/storage_service
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/category.dart';

class StorageService {
  static const String categoriesKey = 'categories_data';

  /// Save the list of categories to SharedPreferences
  static Future<void> saveCategories(List<Category> categories) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> jsonList = categories.map((c) => c.toJson()).toList();
    await prefs.setStringList(categoriesKey, jsonList);
  }

  /// Load the list of categories from SharedPreferences
  static Future<List<Category>> loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(categoriesKey);
    if (jsonList == null) return [];
    return jsonList.map((c) => Category.fromJson(c)).toList();
  }

  /// Clear all stored data (optional)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(categoriesKey);
  }
}
