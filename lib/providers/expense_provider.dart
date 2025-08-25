//expense provider

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/other_expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<OtherExpense> _expenses = [];

  List<OtherExpense> get expenses => _expenses;

  ExpenseProvider() {
    loadExpenses(); // Load saved expenses when provider is initialized
  }

  double get totalOtherExpenses =>
      _expenses.fold(0, (sum, e) => sum + e.amount);

  Future<void> addExpense(String title, double amount) async {
    final expense = OtherExpense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
    );
    _expenses.add(expense);
    notifyListeners();
    await saveExpenses();
  }

  Future<void> deleteExpense(String id) async {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
    await saveExpenses();
  }

  Future<void> saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString =
    json.encode(_expenses.map((e) => e.toMap()).toList());
    await prefs.setString('other_expenses', jsonString);
  }

  Future<void> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('other_expenses');
    if (jsonString != null) {
      final List decoded = json.decode(jsonString);
      _expenses = decoded.map((e) => OtherExpense.fromMap(e)).toList();
      notifyListeners();
    }
  }
}
