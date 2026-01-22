part of 'analysis_bloc.dart';

abstract class AnalysisEvent {
  const AnalysisEvent();
}

class AnalysisFetchEvent extends AnalysisEvent{
  final String mobNum;
  final String fromDate;
  final String toDate;
  const AnalysisFetchEvent(this.mobNum, this.fromDate, this.toDate);



}