
class ExpenseSuccessModel {
  final int id;
  final String date;
  final String category;
  final String description;
  final double amount;
  final int user_id;

  const ExpenseSuccessModel({
    required this.id,
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
    required this.user_id,
  });

  factory ExpenseSuccessModel.fromJson(Map<String, dynamic> json) {
    return ExpenseSuccessModel(
      id: json['id'] as int,
      date: json['date'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      user_id: json['user_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'category': category,
      'description': description,
      'amount': amount,
      'user_id': user_id,
    };
  }
}

// For handling a list of expenses
List<ExpenseSuccessModel> expenseListFromJson(List<dynamic> json) {
  return json.map((expenseJson) => ExpenseSuccessModel.fromJson(expenseJson)).toList();
}

List<Map<String, dynamic>> expenseListToJson(List<ExpenseSuccessModel> expenses) {
  return expenses.map((expense) => expense.toJson()).toList();
}