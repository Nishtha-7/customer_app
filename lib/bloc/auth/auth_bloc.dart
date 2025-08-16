import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/user_model.dart';
import '../../data/repository/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repo;

  AuthBloc(this._repo) : super(const AuthInitial()) {
    on<AuthLoginRequested>((e, emit) async {
      emit(const AuthLoading());
      try {
        final u = await _repo.login(e.email, e.password);
        emit(AuthAuthenticated(u));
      } catch (err) {
        emit(AuthError(err.toString()));
      }
    });

    on<AuthSignupRequested>((e, emit) async {
      emit(const AuthLoading());
      try {
        final u = await _repo.signup(e.name, e.email, e.password);
        emit(AuthAuthenticated(u));
      } catch (err) {
        emit(AuthError(err.toString()));
      }
    });

    on<AuthLogoutRequested>((e, emit) async {
      await _repo.logout();
      emit(const AuthInitial());
    });
  }
}
