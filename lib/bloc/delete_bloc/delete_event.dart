part of 'delete_bloc.dart';

abstract class DeleteEvent{
  const DeleteEvent();
}

class DeleteByIdEvent extends DeleteEvent{
  final String mobNum;
  final String userid;
  const DeleteByIdEvent(this.mobNum,this.userid);
}