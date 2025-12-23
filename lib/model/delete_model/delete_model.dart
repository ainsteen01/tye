import 'delete_model_fail.dart';
import 'delete_model_success.dart';

sealed class DeleteModel{}

class DeleteSuccess extends DeleteModel{
  final DeleteModelSuccess deleteModelSuccess;
  DeleteSuccess(this.deleteModelSuccess);
}

class DeleteFail extends DeleteModel{
  final DeleteModelError deleteModelError;
  DeleteFail(this.deleteModelError);
}