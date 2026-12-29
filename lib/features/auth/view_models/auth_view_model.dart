import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/auth/models/auth_model.dart';
import 'package:tracking/features/auth/services/auth_service.dart';

part 'auth_state.dart';

class AuthViewModel extends Cubit<AuthState> {
  AuthViewModel({AuthService? service})
    : _service = service ?? AuthService(),
      super(AuthInitial());

  final AuthService _service;

  Future<void> signup(Map<String, String> body) async {
    try {
      emit(AuthLoading());
      await _service.authRegister(body);
      emit(AuthRegisterSuccess());
    } catch (e) {
      emit(AuthFailed(e.toString()));
    }
  }

  Future<void> signIn(Map<String, String> body) async {
    try {
      emit(AuthLoading());
      final auth = await _service.authLogin(body);
      emit(AuthLoginSuccess(auth));
    } catch (e) {
      emit(AuthFailed(e.toString()));
    }
  }

  /// Dipakai splash untuk menentukan halaman awal.
  Future<bool> hasSession() async {
    try {
      return await _service.hasSession();
    } catch (_) {
      // Data keystore/keychain korup (mis. setelah restore backup),
      // anggap belum login daripada aplikasi tertahan di splash.
      return false;
    }
  }

  /// Emit [AuthSignOutToken] jika tidak ada sesi, sehingga View bisa
  /// mengarahkan pengguna ke halaman login.
  Future<void> checkToken() async {
    try {
      emit(AuthLoading());
      final hasSession = await _service.hasSession();
      emit(hasSession ? AuthCheckToken() : AuthSignOutToken());
    } catch (e) {
      emit(AuthFailed(e.toString()));
    }
  }

  Future<void> signOut() async {
    try {
      emit(AuthLoading());
      await _service.authLogOut();
      emit(AuthSignOutToken());
    } catch (e) {
      emit(AuthFailed(e.toString()));
    }
  }
}
