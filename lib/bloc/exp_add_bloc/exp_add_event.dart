
part of 'exp_add_bloc.dart';

abstract class ExpenseAddEvent{
  const ExpenseAddEvent();
}

class ExpenseAddEventAction extends ExpenseAddEvent{
  final String mobNUm;
  final String date;
  final String type;
  final String desc;
  final double amt;
  const ExpenseAddEventAction(this.mobNUm,this.date,this.type, this.desc, this.amt);
}