part of 'delete_bloc.dart';

abstract class DeleteEvent{
}

class DeleteByIdEvent extends DeleteEvent{
  final String mobNum;
  final String userid;
  DeleteByIdEvent(this.mobNum,this.userid);
}