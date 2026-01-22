class LoginValidationSuccessModel {
  final int id;
  final DateTime date;
  final String category;
  final String description;
  final double amount;
  final int userId;

  const LoginValidationSuccessModel({
    required this.id,
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
    required this.userId,
  });

  /// From JSON
  factory LoginValidationSuccessModel.fromJson(Map<String, dynamic> json) {
    return LoginValidationSuccessModel(
      id: json['id'] as int,
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      userId: json['user_id'] as int,
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String().split('T').first,
      'category': category,
      'description': description,
      'amount': amount,
      'user_id': userId,
    };
  }
}
