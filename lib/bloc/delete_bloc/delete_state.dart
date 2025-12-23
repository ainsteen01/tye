
part of 'delete_bloc.dart';

abstract class DeleteState{

}

class DeleteInitialState extends DeleteState{}

class DeleteLoaderState extends DeleteState{
}

class DeleteSuccessState extends DeleteState{
  final DeleteSuccess deleteSuccess;
  DeleteSuccessState(this.deleteSuccess);

}

class DeleteFailState extends DeleteState{
  final DeleteFail deleteFail;
  DeleteFailState(this.deleteFail);
}