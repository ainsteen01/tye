import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/repository/expense_repo/expense_repo.dart';

import '../../model/expense_response/expense_model.dart';

part 'expense_event.dart';
part 'expense_state.dart';
class ExpenseBloc extends Bloc<ExpenseEvent,ExpenseState>{
  final ExpenseRepository expenseRepository;
  ExpenseBloc(this.expenseRepository):super(const ExpenseInitialSate()){
    on<ExpenseFetchEvent>((event, emit) async {
      emit(const ExpenseLoaderState());
      final data = await expenseRepository.fetchExpenses(event.mobNum);

      if(data is ExpenseSuccess){
        emit(ExpenseSuccessState(data));

      }else if (data is ExpenseFail){
        emit(ExpenseFailState(data));

      }
    });

  }
}