import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/transaction/services/action_service.dart';

part 'action_delete_state.dart';

class ActionDeleteViewModel extends Cubit<ActionDeleteState> {
  ActionDeleteViewModel({ActionService? service})
    : _service = service ?? ActionService(),
      super(const ActionDeleteInitial());

  final ActionService _service;

  void activate(String newPath) {
    emit(ActionDeleteInitial(isActive: true, path: newPath));
  }

  void deactivate() {
    emit(const ActionDeleteInitial());
  }

  Future<void> deleteData() async {
    final path = state.path;
    if (path.isEmpty) return;

    try {
      // isActive false agar listener tidak memulai ulang timer undo.
      emit(ActionDeleteLoading(isActive: false, path: path));
      await _service.delete(path);
      if (isClosed) return;
      emit(const ActionDeleteSuccess(isActive: false, path: ''));
    } catch (e) {
      if (isClosed) return;
      emit(ActionDeleteFailed(e.toString(), isActive: false, path: ''));
    }
  }
}
