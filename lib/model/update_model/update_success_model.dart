class UpdateSuccessModel {
  final int user_id;
  final int id;
  final DateTime date;
  final String category;
  final String description;
  final double amount;

  const UpdateSuccessModel({
    required this.user_id,
    required this.id,
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
  });

  // Factory constructor from JSON
  factory UpdateSuccessModel.fromJson(Map<String, dynamic> json) {
    return UpdateSuccessModel(
      user_id: json['user_id'] as int,
      id: json['id'] as int,
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'user_id': user_id,
      'id': id,
      'date': date.toIso8601String(),
      'category': category,
      'description': description,
      'amount': amount,
    };
  }

  // Create a copy with updated values
  UpdateSuccessModel copyWith({
    int? user_id,
    int? id,
    DateTime? date,
    String? category,
    String? description,
    double? amount,
  }) {
    return UpdateSuccessModel(
      user_id: user_id ?? this.user_id,
      id: id ?? this.id,
      date: date ?? this.date,
      category: category ?? this.category,
      description: description ?? this.description,
      amount: amount ?? this.amount,
    );
  }

  @override
  String toString() {
    return 'Expense(status: $user_id, id: $id, date: $date, category: $category, description: $description, amount: $amount)';
  }
}