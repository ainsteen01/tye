
part of 'flitered_transaction_bloc.dart';
abstract class FilteredTransactionEvent {
  const FilteredTransactionEvent();
}

class FilterFetchTransaction extends FilteredTransactionEvent{
  final String mobNum;
  final String fromDate;
  final String toDate;
  const FilterFetchTransaction(this.mobNum, this.fromDate, this.toDate);
}