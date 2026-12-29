import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/models/refparameter_model.dart';
import 'package:tracking/services/reffparam_service.dart';

part 'reffparam_state.dart';

class ReffparamCubit extends Cubit<ReffparamState> {
  ReffparamCubit() : super(ReffparamInitial());

  Future<void> fetchReffParam() async {
    try {
      emit(ReffparamLoading());
      final result = await ReffparamService().getReffParam();
      if (isClosed) return;
      emit(ReffparamSuccess(result));
    } catch (e) {
      if (isClosed) return;
      emit(ReffparamFailed(e.toString()));
    }
  }
}
