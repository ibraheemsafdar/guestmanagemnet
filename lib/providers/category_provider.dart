//providers/category_provider

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/category.dart';
import '../models/guest_entry.dart';
import '../services/storage_service.dart';

class CategoryProvider extends ChangeNotifier {
  List<Category> _categories = [];
  final uuid = Uuid();

  List<Category> get categories => _categories;

  CategoryProvider() {
    loadCategories();
  }

  /// Load categories from SharedPreferences
  Future<void> loadCategories() async {
    _categories = await StorageService.loadCategories();
    notifyListeners();
  }
  String exportCategoriesAsJson() {
    final categoriesMap = _categories.map((category) => category.toMap()).toList();
    return jsonEncode(categoriesMap);
  }
  void importCategoriesFromJson(String jsonString) {
    final List<dynamic> decoded = jsonDecode(jsonString);
    _categories = decoded.map((c) => Category.fromMap(c)).toList();
    saveCategories();
    notifyListeners();
  }

  /// Add a new category
  void addCategory(String name) {
    final newCategory = Category(id: uuid.v4(), name: name, guests: []);
    _categories.add(newCategory);
    saveCategories();
    notifyListeners();
  }

  /// Delete a category
  void deleteCategory(String categoryId) {
    _categories.removeWhere((c) => c.id == categoryId);
    saveCategories();
    notifyListeners();
  }

  /// Add a guest to a category
  void addGuest(String categoryId, GuestEntry guest) {
    final category =
    _categories.firstWhere((c) => c.id == categoryId, orElse: () => throw Exception('Category not found'));
    category.guests.add(guest);
    saveCategories();
    notifyListeners();
  }

  /// Edit a guest in a category
  void editGuest(String categoryId, GuestEntry updatedGuest) {
    final category =
    _categories.firstWhere((c) => c.id == categoryId, orElse: () => throw Exception('Category not found'));
    final index = category.guests.indexWhere((g) => g.id == updatedGuest.id);
    if (index != -1) {
      category.guests[index] = updatedGuest;
      saveCategories();
      notifyListeners();
    }
  }

  /// Delete a guest from a category
  void deleteGuest(String categoryId, String guestId) {
    final category =
    _categories.firstWhere((c) => c.id == categoryId, orElse: () => throw Exception('Category not found'));
    category.guests.removeWhere((g) => g.id == guestId);
    saveCategories();
    notifyListeners();
  }

  /// Save categories to SharedPreferences
  void saveCategories() {
    StorageService.saveCategories(_categories);
  }
}
