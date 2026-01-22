
part of 'update_bloc.dart';

abstract class UpdateState{
  const UpdateState();
}

class UpdateInitialState extends UpdateState{
  const UpdateInitialState();
}

class UpdateLoaderState extends UpdateState{
  const UpdateLoaderState();
}

class UpdateSuccessState extends UpdateState{
  final UpdateSuccess updateSuccess;
  const UpdateSuccessState(this.updateSuccess);
}

class UpdateFailState extends UpdateState{
  final UpdateFail updateFail;
  const UpdateFailState(this.updateFail);
}