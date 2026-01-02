part of 'date_wise_bloc.dart';

abstract class DateWiseEvent{}

class FetchDateWiseEvent extends DateWiseEvent{
  final String mobNum;
  FetchDateWiseEvent(this.mobNum);
}