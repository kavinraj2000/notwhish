import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:notewish/src/auth/repo/auth_repo.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Authrepo repo;
  AuthBloc(this.repo) : super(AuthState.initial()) {
    on<SignUpEvent>(_onsignevent);
    on<LoginEvent>(_onLoginevent);
    on<LogoutEvent>(_onlogoutevent);
  }

  Future<void> _onsignevent(SignUpEvent event, Emitter<AuthState> emit) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      await repo.signin(event.email, event.email);
      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.failure, message: 'signin failed $e'),
      );
    }
  }

  Future<void> _onLoginevent(LoginEvent event, Emitter<AuthState> emit) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      await repo.login(event.email, event.email);
      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.failure, message: 'login failed $e'),
      );
    }
  }
    Future<void> _onlogoutevent(LogoutEvent event, Emitter<AuthState> emit) async {
    try {
      await repo.logout();
      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.failure, message: 'logout failed $e'),
      );
    }
  }
}
