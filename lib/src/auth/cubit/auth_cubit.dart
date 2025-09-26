import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/user/app_user.dart';
import 'package:planet_chat/src/utils/storage/storage.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Storage storage;
  static const _userKey = 'current_user';

  AuthCubit({required this.storage}) : super(Unauthenticated()) {
    checkLogIn();
  }

  AppUser? _appUser;

  Future<void> checkLogIn() async {
    if (state is AuthLoading) return;
    emit(AuthLoading());

    final savedUser = storage.getString(_userKey);
    if (savedUser != null) {
      _appUser = AppUser.fromMap(jsonDecode(savedUser));
      emit(AuthSignedIn(user: _appUser!));
    } else {
      emit(Unauthenticated());
    }
  }

  AppUser? currentUser() => _appUser;

  bool isLoggedIn() => _appUser != null;

  Future<void> logIn() async {
    if (state is AuthLoading) return;
    emit(AuthLoading());
    _appUser = AppUser.emptyUser;

    await storage.saveString(_userKey, jsonEncode(_appUser?.toJson()));

    emit(AuthSignedIn(user: _appUser!));
  }

  Future<void> logOut() async {
    if (state is AuthLoading) return;
    emit(AuthLoading());

    _appUser = null;

    await storage.clear();

    emit(Unauthenticated());
  }

  Future<void> signUp() async {
    if (state is AuthLoading) return;
    emit(AuthLoading());

    _appUser = AppUser.emptyUser;

    await storage.saveString(_userKey, jsonEncode(_appUser?.toJson()));

    emit(AuthSignedIn(user: _appUser!));
  }
}
