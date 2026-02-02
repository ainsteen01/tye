import 'dart:convert';
import '../../model/update_model/update_fail_model.dart';
import '../../model/update_model/update_model.dart';
import 'package:http/http.dart' as http;

import '../../model/update_model/update_success_model.dart';
import '../../utils.dart';

class UpdateRepository {
  Future<UpdateModel> updateData(
    String mobNum,
    String id,
    String date,
    String type,
    String desc,
    double amount,
  ) async {
    final uri = Uri.parse(
      "${APP_BASE_URL}items/$id?mobile=$mobNum",
    );
    final request = await http.put(
      uri,
      body: jsonEncode({
        "date": date,
        "category": type,
        "description": desc,
        "amount": amount,
      }),
      headers: {"Content-Type": "application/json"},
    );
// print({
//   "id": id,
//   "date": date,
//   "category": type,
//   "description": desc,
//   "amount": amount,
// });
// print("response ${request.body}");
    final data = jsonDecode(request.body);
    if (request.statusCode == 200) {
      return UpdateSuccess(UpdateSuccessModel.fromJson(data));
    } else {
      return UpdateFail(UpdateFailModel.fromJson(data));
    }
  }
}
