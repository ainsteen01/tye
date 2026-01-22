part of 'date_wise_bloc.dart';

abstract class DateWiseEvent{
  const DateWiseEvent();
}

class FetchDateWiseEvent extends DateWiseEvent{
  final String mobNum;
  const FetchDateWiseEvent(this.mobNum);
}