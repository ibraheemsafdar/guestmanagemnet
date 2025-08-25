//other expense
class OtherExpense {
  String id;
  String title;
  double amount;

  OtherExpense({
    required this.id,
    required this.title,
    required this.amount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
    };
  }

  factory OtherExpense.fromMap(Map<String, dynamic> map) {
    return OtherExpense(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
    );
  }
}
