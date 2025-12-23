class AddTransactionResponse {
  final String status;
  final int id;
  final TransactionItem item;

  AddTransactionResponse({
    required this.status,
    required this.id,
    required this.item,
  });

  factory AddTransactionResponse.fromJson(Map<String, dynamic> json) {
    return AddTransactionResponse(
      status: json['status'] as String,
      id: json['id'] as int,
      item: TransactionItem.fromJson(json['item'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'id': id,
      'item': item.toJson(),
    };
  }
}

class TransactionItem {
  final String date;
  final String category;
  final String description;
  final double amount;

  TransactionItem({
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      date: json['date'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'category': category,
      'description': description,
      'amount': amount,
    };
  }
}