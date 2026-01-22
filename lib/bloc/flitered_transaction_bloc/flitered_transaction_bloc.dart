import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/repository/fliter_transaction_repository/filter_transaction_repository.dart';

import '../../model/flitered_transaction_model/filtered_transaction_model.dart';

part 'filtered_transaction_state.dart';
part 'flitered_transaction_event.dart';

class FilterTransactionBloc extends Bloc<FilteredTransactionEvent, FilteredTransactionState>{
  final FilterTransactionRepository filterTransactionRepository;
  FilterTransactionBloc(this.filterTransactionRepository):super(const FilteredTransactionInitialState()){
    on<FilterFetchTransaction>((event , emit) async {
      emit(const FilteredTransactionLoaderState());
      final data = await filterTransactionRepository.getFilterTransactions(event.mobNum, event.fromDate, event.toDate);
      if(data is FilteredTransactionSuccess){
        emit(FilteredTransactionSuccessState(data));
      }else if(data is FilteredTransactionFail){
        emit(FilteredTransactionFailState(data));
      }
    });
  }
}