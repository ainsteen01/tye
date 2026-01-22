import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/add_expense_model/add_expense_model.dart';
import '../../repository/expense_add_repo/expense_add_repo.dart';

part 'exp_add_event.dart';
part 'exp_add_state.dart';



class ExpenseAddBloc extends Bloc<ExpenseAddEvent, ExpAddState>{
  final AddExpenseRepository expenseRepository;
  ExpenseAddBloc(this.expenseRepository):super(const ExpInitialState()){
    on<ExpenseAddEventAction>((event , emit) async {
      if(event.date.isNotEmpty && event.type.isNotEmpty && event.desc.isNotEmpty && event.amt!=null){
        emit(const ExpAddLoader());
        final data = await expenseRepository.addExpense(event.mobNUm,event.date, event.type, event.desc, event.amt);
        if(data is AddExpenseSuccess){
          emit(ExpAddSuccessState(data));
        }else if(data is AddExpenseFail){
          emit(EventAddFailState(data));
        }
      }else{
        emit(ExpAddOtherError("Empty fields not allowed"));
      }
    });
  }
}