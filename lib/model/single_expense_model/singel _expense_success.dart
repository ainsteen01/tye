import 'dart:convert';

class SingleExpense {
  final int id;
  final String date;
  final String category;
  final String description;
  final double amount;

  const SingleExpense({
    required this.id,
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
  });

  // Factory constructor to create Expense from JSON
  factory SingleExpense.fromJson(Map<String, dynamic> json) {
    return SingleExpense(
      id: json['id'] as int,
     // date: DateTime.parse(json['date'] as String),
      date: json['date'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }

  // Convert Expense to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
     // 'date': date.toIso8601String().substring(0, 10), // Format as YYYY-MM-DD
      'date': date,
      'category': category,
      'description': description,
      'amount': amount,
    };
  }

  // Method to create Expense from JSON string
  static SingleExpense fromJsonString(String jsonString) {
    final Map<String, dynamic> json = jsonDecode(jsonString);
    return SingleExpense.fromJson(json);
  }

  // Method to convert Expense to JSON string
  String toJsonString() {
    return jsonEncode(toJson());
  }

  // Copy with method for immutable updates
  SingleExpense copyWith({
    int? id,
    String? date,
    String? category,
    String? description,
    double? amount,
  }) {
    return SingleExpense(
      id: id ?? this.id,
      ///date: date ?? this.date,
      date: date ?? this.date,
      category: category ?? this.category,
      description: description ?? this.description,
      amount: amount ?? this.amount,
    );
  }

  @override
  String toString() {
    return 'Expense(id: $id, date: $date, category: $category, description: $description, amount: $amount)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is SingleExpense &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              date == other.date &&
              category == other.category &&
              description == other.description &&
              amount == other.amount;

  @override
  int get hashCode =>
      id.hashCode ^
      date.hashCode ^
      category.hashCode ^
      description.hashCode ^
      amount.hashCode;
}