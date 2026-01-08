import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/date_wise_transaction/date_wise_transaction.dart';
import '../../repository/date_wise_transaction/date_wise_transaction_repository.dart';

part 'date_wise_event.dart';
part 'date_wise_state.dart';


class DateWiseBloc extends Bloc<DateWiseEvent, DateWiseState>{
  final DateWiseTransactionRepository dateWiseTransactionRepository;
  DateWiseBloc(this.dateWiseTransactionRepository):super(DateWiseInitialState()){
    on<FetchDateWiseEvent>((event , emit) async {
      emit(DateWiseLoaderState());
      final data =  await dateWiseTransactionRepository.fetchDateWiseReport(event.mobNum);
      if(data is DateWiseTransactionSuccess){
        emit(DateWiseSuccessState(data));
      }else if(data is DateWiseTransactionFail){
        emit(DateWiseFailState(data));
      }
    });
  }
}