import '../../user/app_user.dart';

class AuthState {}

class Unauthenticated extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSignedIn extends AuthState {
  final AppUser user;

  AuthSignedIn({required this.user});
}

class AuthFailure extends AuthState {
  final String errMessage;

  AuthFailure({required this.errMessage});
}
