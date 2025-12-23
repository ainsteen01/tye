
part of 'update_bloc.dart';

abstract class UpdateState{}

class UpdateInitialState extends UpdateState{}

class UpdateLoaderState extends UpdateState{}

class UpdateSuccessState extends UpdateState{
  final UpdateSuccess updateSuccess;
  UpdateSuccessState(this.updateSuccess);
}

class UpdateFailState extends UpdateState{
  final UpdateFail updateFail;
  UpdateFailState(this.updateFail);
}