part of 'date_wise_bloc.dart';
abstract class DateWiseState{}

class DateWiseInitialState extends DateWiseState{}

class DateWiseLoaderState extends DateWiseState{}

class DateWiseSuccessState extends DateWiseState{
  final DateWiseTransactionSuccess dateWiseTransactionSuccess;
  DateWiseSuccessState(this.dateWiseTransactionSuccess);
}

class DateWiseFailState extends DateWiseState{
  final DateWiseTransactionFail dateWiseTransactionFail;
  DateWiseFailState(this.dateWiseTransactionFail);
}