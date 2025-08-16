part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  const AuthLoginRequested(this.email, this.password);
}

class AuthSignupRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  const AuthSignupRequested(this.name, this.email, this.password);
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
