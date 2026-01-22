part of 'update_bloc.dart';
abstract class UpdateEvent{
  const UpdateEvent();
}

class UpdateEventOnId extends UpdateEvent{
  final String mobNum;
  final String userId;
  final String date;
  final String category;
  final String description;
  final double amount;
  const UpdateEventOnId(this.mobNum,this.userId,  this.date,this.category, this.description, this.amount);

}