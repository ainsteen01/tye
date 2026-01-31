import 'delete_model_fail.dart';
import 'delete_model_success.dart';

sealed class DeleteModel{
  const DeleteModel();
}

class DeleteSuccess extends DeleteModel{
  final DeleteModelSuccess deleteModelSuccess;
  const DeleteSuccess(this.deleteModelSuccess);
}

class DeleteFail extends DeleteModel{
  final DeleteModelError deleteModelError;
  const DeleteFail(this.deleteModelError);
}