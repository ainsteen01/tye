part of 'date_wise_bloc.dart';
abstract class DateWiseState{
  const DateWiseState();
}

class DateWiseInitialState extends DateWiseState{
  const DateWiseInitialState();
}

class DateWiseLoaderState extends DateWiseState{
  const DateWiseLoaderState();
}

class DateWiseSuccessState extends DateWiseState{
  final DateWiseTransactionSuccess dateWiseTransactionSuccess;
  const DateWiseSuccessState(this.dateWiseTransactionSuccess);
}

class DateWiseFailState extends DateWiseState{
  final DateWiseTransactionFail dateWiseTransactionFail;
  const DateWiseFailState(this.dateWiseTransactionFail);
}