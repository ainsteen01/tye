// transaction_summary.dart
import 'dart:convert';

class DateWiseTransactionSuccessModel {
  final DateTime date;
  final double totalAmount;
  final int transactionCount;

  const DateWiseTransactionSuccessModel({
    required this.date,
    required this.totalAmount,
    required this.transactionCount,
  });

  factory DateWiseTransactionSuccessModel.fromJson(Map<String, dynamic> json) {
    return DateWiseTransactionSuccessModel(
      date: DateTime.parse(json['date']),
      totalAmount: (json['total_amount'] as num).toDouble(),
      transactionCount: json['transaction_count'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'total_amount': totalAmount,
      'transaction_count': transactionCount,
    };
  }
}

// Helper function to parse the entire list
List<DateWiseTransactionSuccessModel> parseTransactionSummaries(String jsonString) {
  final List<dynamic> jsonList = jsonDecode(jsonString);
  return jsonList
      .map((json) => DateWiseTransactionSuccessModel.fromJson(json))
      .toList();
}

// Usage
// void main() {
//   final jsonString = '''[... your JSON here ...]''';
//   final summaries = parseTransactionSummaries(jsonString);
//
//   // Access data
//   for (final summary in summaries) {
//     print('Date: ${summary.date}');
//     print('Total: \$${summary.totalAmount}');
//     print('Count: ${summary.transactionCount}');
//   }
// }