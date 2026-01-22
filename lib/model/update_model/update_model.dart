import 'package:tye/model/update_model/update_fail_model.dart';
import 'package:tye/model/update_model/update_success_model.dart';

sealed class UpdateModel{
  const UpdateModel();
}

class UpdateSuccess extends UpdateModel{
  final UpdateSuccessModel updateSuccessModel;
  const UpdateSuccess(this.updateSuccessModel);
}


class UpdateFail extends UpdateModel{
  final UpdateFailModel updateFailModel;
  const UpdateFail(this.updateFailModel);
}