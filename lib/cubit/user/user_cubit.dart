import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/models/user_model.dart';
import 'package:tracking/services/user_service.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  Future<void> fetchInitiate() async {
    try {
      emit(UserLoading());
      final userProfile = await UserService().getUserProfile();
      if (isClosed) return;
      emit(UserSuccess(userProfile: userProfile));
    } catch (e) {
      if (isClosed) return;
      emit(UserFailed(e.toString()));
    }
  }
}
