part of 'delete_bloc.dart';

abstract class DeleteEvent{
}

class DeleteByIdEvent extends DeleteEvent{
  final String userid;
  DeleteByIdEvent(this.userid);
}