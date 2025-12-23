
part of 'exp_add_bloc.dart';

abstract class ExpenseAddEvent{}

class ExpenseAddEventAction extends ExpenseAddEvent{
  final String date;
  final String type;
  final String desc;
  final double amt;
  ExpenseAddEventAction(this.date,this.type, this.desc, this.amt);
}