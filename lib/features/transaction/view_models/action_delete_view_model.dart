import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/services/action_service.dart';

part 'action_delete_state.dart';

class ActionDeleteCubit extends Cubit<ActionDeleteState> {
  ActionDeleteCubit() : super(const ActionDeleteInitial());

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
      await ActionService().delete(path);
      if (isClosed) return;
      emit(const ActionDeleteSuccess(isActive: false, path: ''));
    } catch (e) {
      if (isClosed) return;
      emit(ActionDeleteFailed(e.toString(), isActive: false, path: ''));
    }
  }
}
