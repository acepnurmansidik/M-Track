import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/profile/models/user_model.dart';
import 'package:tracking/features/profile/services/user_service.dart';

part 'user_state.dart';

class UserViewModel extends Cubit<UserState> {
  UserViewModel({UserService? service})
    : _service = service ?? UserService(),
      super(UserInitial());

  final UserService _service;

  Future<void> fetchInitiate() async {
    try {
      emit(UserLoading());
      final userProfile = await _service.getUserProfile();
      if (isClosed) return;
      emit(UserSuccess(userProfile: userProfile));
    } catch (e) {
      if (isClosed) return;
      emit(UserFailed(e.toString()));
    }
  }
}
