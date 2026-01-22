class FilteredTransactionSuccessModel {
  final int userId;
  final String mobile;
  final DateTime startDate;
  final DateTime endDate;
  final double totalAmount;
  final int transactionCount;
  final List<TransactionItem> items;

  const FilteredTransactionSuccessModel({
    required this.userId,
    required this.mobile,
    required this.startDate,
    required this.endDate,
    required this.totalAmount,
    required this.transactionCount,
    required this.items,
  });

  factory FilteredTransactionSuccessModel.fromJson(Map<String, dynamic> json) {
    return FilteredTransactionSuccessModel(
      userId: json['user_id'] as int,
      mobile: json['mobile'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      totalAmount: (json['total_amount'] as num).toDouble(),
      transactionCount: json['transaction_count'] as int,
      // items: (json['items'] as List)
      //     .map((item) => TransactionItem.fromJson(item))
      //     .toList(),
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) => TransactionItem.fromJson(item))
          .toList(),

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'mobile': mobile,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'total_amount': totalAmount,
      'transaction_count': transactionCount,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class TransactionItem {
  final int id;
  final int userId;
  final DateTime date;
  final String category;
  final String description;
  final double amount;

  const TransactionItem({
    required this.id,
    required this.userId,
    required this.date,
    required this.category,
    required this.description,
    required this.amount,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      date: DateTime.parse(json['date'] as String),
      category: (json['category'] as String).trim(),
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date.toIso8601String(),
      'category': category,
      'description': description,
      'amount': amount,
    };
  }
}