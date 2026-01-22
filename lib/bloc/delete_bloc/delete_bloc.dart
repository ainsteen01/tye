
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/delete_model/delete_model.dart';
import '../../repository/delete_repository/delete_repository.dart';

part 'delete_event.dart';
part 'delete_state.dart';


class DeleteBloc extends Bloc<DeleteEvent, DeleteState>{
  final DeleteRepository deleteRepository;
  DeleteBloc(this.deleteRepository):super(const DeleteInitialState()){
    on<DeleteByIdEvent>((event , emit) async {
      emit(const DeleteLoaderState());
      final data = await deleteRepository.deleteData(event.mobNum,event.userid);
      if(data is DeleteSuccess){
        emit(DeleteSuccessState(data));
      }else if (data is DeleteFail){
        emit(DeleteFailState(data));
      }
    });

  }
}