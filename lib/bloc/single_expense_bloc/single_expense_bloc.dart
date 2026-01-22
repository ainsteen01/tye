import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/single_expense_model/single_expense_model.dart';
import '../../repository/single_expense_repo/single_expense_repository.dart';

part 'single_expense_event.dart';
part 'single_expense_state.dart';


class SingleExpenseBloc extends Bloc<SingleExpenseEvent, SingleExpenseState>{
  final SingleExpenseRepository singleExpenseRepository;
  SingleExpenseBloc(this.singleExpenseRepository):super(const SingleExpenseInitialState()){
    on<SingleExpenseFetchEvent>((event,emit) async {
      emit(const SingleExpenseLoaderState());
      final data =  await singleExpenseRepository.fetchEachExpense(event.mobNum,event.userId);
      if(data is SingleExpenseModelSuccess){
        emit(SingleExpenseSuccessState(data));
      }else if(data is SingleExpenseModelFail){
        emit(SingleExpenseFailState(data));
      }
    });
  }
}