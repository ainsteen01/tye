
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/analysis_model/analysis_model.dart';
import '../../repository/analysis_repository/analysis_repository.dart';

part 'analysis_event.dart';
part 'analysis_state.dart';


class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState>{
  final AnalysisRepository analysisRepository;
  AnalysisBloc(this.analysisRepository):super(const AnalysisInitialState()){
    on<AnalysisFetchEvent>((event, emit) async {
      emit(const AnalysisLoaderState());
      final data =  await analysisRepository.fetchAnalysisData(event.mobNum, event.fromDate, event.toDate);
      if(data is AnalysisWorkingModel){
        emit( AnalysisSuccessState(data));
      }else if(data is AnalysisFailModel){
        emit(AnalysisFailState(data));
      }
    });
  }
}