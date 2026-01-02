import 'date_wise_transaction_success.dart';

sealed class DateWiseTransaction{}

class DateWiseTransactionSuccess extends DateWiseTransaction{
  final List<DateWiseTransactionSuccessModel> dateWiseTransactionSuccessModel;
  DateWiseTransactionSuccess(this.dateWiseTransactionSuccessModel);
}

class DateWiseTransactionFail extends DateWiseTransaction{
  final String failMsg;
  DateWiseTransactionFail(this.failMsg);
}