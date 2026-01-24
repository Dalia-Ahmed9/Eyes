abstract class AuthState {}

// for register
class InitialAuthState extends AuthState {}

class LodingAuthState extends AuthState {}

class SuccessAuthState extends AuthState {}

class ErrorAuthState extends AuthState {
  final String error;
  ErrorAuthState(this.error);
}
