
part of 'delete_bloc.dart';

abstract class DeleteState{
const DeleteState();
}

class DeleteInitialState extends DeleteState{
  const DeleteInitialState();
}

class DeleteLoaderState extends DeleteState{
  const DeleteLoaderState();
}

class DeleteSuccessState extends DeleteState{
  final DeleteSuccess deleteSuccess;
  const DeleteSuccessState(this.deleteSuccess);

}

class DeleteFailState extends DeleteState{
  final DeleteFail deleteFail;
  const DeleteFailState(this.deleteFail);
}