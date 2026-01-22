part of 'analysis_bloc.dart';
abstract class AnalysisState {
  const AnalysisState();
}

class AnalysisInitialState extends AnalysisState{
  const AnalysisInitialState();
}

class AnalysisLoaderState extends AnalysisState{
  const AnalysisLoaderState();
}

class AnalysisSuccessState extends AnalysisState{
  final AnalysisWorkingModel analysisWorkingModel;
  const AnalysisSuccessState(this.analysisWorkingModel);

}

class AnalysisFailState extends AnalysisState{
  final AnalysisFailModel analysisFailModel;
  const AnalysisFailState(this.analysisFailModel);
}