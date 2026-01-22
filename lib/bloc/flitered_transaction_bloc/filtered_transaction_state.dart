
part of 'flitered_transaction_bloc.dart';

abstract class FilteredTransactionState {
  const FilteredTransactionState();
}

class FilteredTransactionInitialState extends FilteredTransactionState{
  const FilteredTransactionInitialState();
}

class FilteredTransactionLoaderState extends FilteredTransactionState{
  const FilteredTransactionLoaderState();
}


class FilteredTransactionSuccessState extends FilteredTransactionState{
  final FilteredTransactionSuccess filteredTransactionSuccess;
  const FilteredTransactionSuccessState(this.filteredTransactionSuccess);
}


class FilteredTransactionFailState extends FilteredTransactionState{
  final FilteredTransactionFail filteredTransactionFail;
  const FilteredTransactionFailState(this.filteredTransactionFail);
}