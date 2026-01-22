import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/repository/update_repository/update_repository.dart';

import '../../model/update_model/update_model.dart';

part 'update_event.dart';
part 'update_state.dart';

class UpdateBloc extends Bloc<UpdateEvent, UpdateState>{
  final UpdateRepository updateRepository;
  UpdateBloc(this.updateRepository):super(const UpdateInitialState()){
    on<UpdateEventOnId>((event , emit) async {
      emit(const UpdateLoaderState());
      final data = await updateRepository.updateData(event.mobNum,event.userId, event.date, event.category, event.description, event.amount);
      if(data is UpdateSuccess){
        emit(UpdateSuccessState(data));
      }else if(data is UpdateFail){
        emit(UpdateFailState(data));
      }

    });
  }
}