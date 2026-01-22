import 'analysis_success_model.dart';

sealed class AnalysisModel {}

class AnalysisWorkingModel extends AnalysisModel{
  final AnalysisModelSuccess analysisModelSuccess;
  AnalysisWorkingModel(this.analysisModelSuccess);
}

class AnalysisFailModel extends AnalysisModel{
  final String analysisError;
  AnalysisFailModel(this.analysisError);
}