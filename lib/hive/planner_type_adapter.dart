
import 'package:hive/hive.dart';
part 'planner_type_adapter.g.dart'; // generated file
@HiveType(typeId: 0)
class PlannerTypeAdapter extends HiveObject{
  @HiveField(0)
   final String dueDate;

  @HiveField(1)
  final String purpose;

  @HiveField(2)
  final double dueAmount;
  
  @HiveField(3)
  final double dailySaving;

  @HiveField(4)
  final double pendingAmount;

    PlannerTypeAdapter(
      {required  this.dueDate, required this.purpose, required this.dueAmount, required this.dailySaving, required this.pendingAmount});


}