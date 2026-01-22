import 'date_wise_transaction_success.dart';

sealed class DateWiseTransaction{
  const DateWiseTransaction();
}

class DateWiseTransactionSuccess extends DateWiseTransaction{
  final List<DateWiseTransactionSuccessModel> dateWiseTransactionSuccessModel;
  const DateWiseTransactionSuccess(this.dateWiseTransactionSuccessModel);
}

class DateWiseTransactionFail extends DateWiseTransaction{
  final String failMsg;
  const DateWiseTransactionFail(this.failMsg);
}