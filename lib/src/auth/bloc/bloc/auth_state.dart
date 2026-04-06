part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, success, failure, unauthenticated }

class AuthState extends Equatable {
  final AuthStatus status;
  final String message;

  const AuthState({required this.message, required this.status});

  factory AuthState.initial() {
    return const AuthState(message: '', status: AuthStatus.initial);
  }

  AuthState copyWith({AuthStatus? status, String? message}) {
    return AuthState(
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [status, message];
}
