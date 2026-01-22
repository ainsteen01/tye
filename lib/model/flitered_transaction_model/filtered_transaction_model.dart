import 'flitered_transaction_success_model.dart';

sealed class FilteredTransactionModel {
  const FilteredTransactionModel();
}

class FilteredTransactionSuccess extends FilteredTransactionModel{
  final FilteredTransactionSuccessModel filteredTransactionSuccess;
  const FilteredTransactionSuccess(this.filteredTransactionSuccess);
}


class FilteredTransactionFail extends FilteredTransactionModel{
  final String error;
  const FilteredTransactionFail(this.error);
}