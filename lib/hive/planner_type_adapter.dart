
import 'package:hive/hive.dart';
part 'planner_type_adapter.g.dart'; // generated file
@HiveType(typeId: 0)
class PlannerTypeAdapter extends HiveObject{
  @HiveField(0)
   String dueDate;

  @HiveField(1)
   String purpose;

  @HiveField(2)
   double dueAmount;
  
  @HiveField(3)
   double dailySaving;

  @HiveField(4)
   double pendingAmount;

   PlannerTypeAdapter(
      {required this.dueDate, required this.purpose, required this.dueAmount, required this.dailySaving, required this.pendingAmount});


}