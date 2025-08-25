// models/guest_entry.dart
import 'dart:convert';

class GuestEntry {
  String id;
  String familyName;
  int men;
  int women;
  int children;

  GuestEntry({
    required this.id,
    required this.familyName,
    required this.men,
    required this.women,
    required this.children,
  });

  int get totalPeople => men + women + children;
  int get dinnerCost => totalPeople * 2500;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'familyName': familyName,
      'men': men,
      'women': women,
      'children': children,
    };
  }

  factory GuestEntry.fromMap(Map<String, dynamic> map) {
    return GuestEntry(
      id: map['id'] ?? '',
      familyName: map['familyName'] ?? '',
      men: map['men'] ?? 0,
      women: map['women'] ?? 0,
      children: map['children'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory GuestEntry.fromJson(String source) {
    try {
      final map = json.decode(source);
      return GuestEntry.fromMap(map);
    } catch (e) {
      print("GuestEntry.fromJson error: $e");
      return GuestEntry(id: '', familyName: '', men: 0, women: 0, children: 0);
    }
  }
}
