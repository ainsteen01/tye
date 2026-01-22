import 'analysis_success_model.dart';

sealed class AnalysisModel {
  const AnalysisModel();
}

class AnalysisWorkingModel extends AnalysisModel{
  final AnalysisModelSuccess analysisModelSuccess;
  const AnalysisWorkingModel(this.analysisModelSuccess);
}

class AnalysisFailModel extends AnalysisModel{
  final String analysisError;
  const AnalysisFailModel(this.analysisError);
}