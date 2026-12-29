import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/transaction/models/refparameter_model.dart';
import 'package:tracking/features/transaction/services/reffparam_service.dart';

part 'reffparam_state.dart';

class ReffparamViewModel extends Cubit<ReffparamState> {
  ReffparamViewModel({ReffparamService? service})
    : _service = service ?? ReffparamService(),
      super(ReffparamInitial());

  final ReffparamService _service;

  Future<void> fetchReffParam() async {
    try {
      emit(ReffparamLoading());
      final result = await _service.getReffParam();
      if (isClosed) return;
      emit(ReffparamSuccess(result));
    } catch (e) {
      if (isClosed) return;
      emit(ReffparamFailed(e.toString()));
    }
  }
}
