part of 'update_bloc.dart';
abstract class UpdateEvent{}

class UpdateEventOnId extends UpdateEvent{
  final String userId;
  final String date;
  final String category;
  final String description;
  final double amount;
  UpdateEventOnId(this.userId,  this.date,this.category, this.description, this.amount);

}