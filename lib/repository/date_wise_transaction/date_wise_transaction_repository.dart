import 'dart:convert';

import '../../model/date_wise_transaction/date_wise_transaction.dart';
import 'package:http/http.dart' as http;

import '../../model/date_wise_transaction/date_wise_transaction_success.dart';
import '../../utils.dart';

class DateWiseTransactionRepository {
  Future<DateWiseTransaction> fetchDateWiseReport(String mobNum) async {
    final uri = Uri.parse(
      "${APP_BASE_URL}items/daily/$mobNum",
    );
    final request = await http.get(
      uri,
      headers: {"Content-Type": "application/json"},
    );
   // print("DateWiseTransactionRepository");
    print(request.body);
    if (request.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(request.body);

      final List<DateWiseTransactionSuccessModel> data = jsonList
          .map(
            (e) => DateWiseTransactionSuccessModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList();

      return DateWiseTransactionSuccess(data);
    } else {
      return DateWiseTransactionFail("Failed to get data");
    }
  }
}
