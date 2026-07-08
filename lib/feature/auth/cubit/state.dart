sealed class AuthState {}
class AuthInitail extends AuthState {}
class AuthLoading extends AuthState {}
class AuthLoginSuccess extends AuthState {
  final String message;
  AuthLoginSuccess(this.message);
}
class AuthSingUpSuccess extends AuthState {
  final String message;
  AuthSingUpSuccess(this.message);
}
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

