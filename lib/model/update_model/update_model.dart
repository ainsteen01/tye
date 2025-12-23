import 'package:tye/model/update_model/update_fail_model.dart';
import 'package:tye/model/update_model/update_success_model.dart';

sealed class UpdateModel{}

class UpdateSuccess extends UpdateModel{
  final UpdateSuccessModel updateSuccessModel;
  UpdateSuccess(this.updateSuccessModel);
}


class UpdateFail extends UpdateModel{
  final UpdateFailModel updateFailModel;
  UpdateFail(this.updateFailModel);
}