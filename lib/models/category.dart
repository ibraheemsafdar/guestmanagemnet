// models/category.dart
import 'dart:convert';
import 'guest_entry.dart';

class Category {
  String id;
  String name;
  List<GuestEntry> guests;

  Category({
    required this.id,
    required this.name,
    required this.guests,
  });

  int get totalGuests =>
      guests.fold(0, (sum, guest) => sum + guest.totalPeople);

  int get totalExpense =>
      guests.fold(0, (sum, guest) => sum + guest.dinnerCost);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'guests': guests.map((g) => g.toMap()).toList(),
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      guests: map['guests'] != null
          ? List<GuestEntry>.from(
          (map['guests'] as List).map((x) => GuestEntry.fromMap(x)))
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory Category.fromJson(String source) {
    try {
      final map = json.decode(source);
      return Category.fromMap(map);
    } catch (e) {
      print("Category.fromJson error: $e");
      return Category(id: '', name: '', guests: []);
    }
  }
}
