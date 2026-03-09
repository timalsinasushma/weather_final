import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Map<String, String> _registeredUsers = {}; // simple in-memory store

  AuthBloc() : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutEvent>(_onLogout);
    on<RegisterRequested>(_onRegisterRequested);
  }

  Future<void> _onLoginRequested(
      LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (_registeredUsers.containsKey(event.email) &&
        _registeredUsers[event.email] == event.password) {
      emit(AuthAuthenticated());
    } else {
      emit(AuthFailure("User not registered or invalid password"));
    }
  }

  void _onLogout(LogoutEvent event, Emitter<AuthState> emit) {
    emit(AuthUnauthenticated());
  }

  void _onRegisterRequested(
      RegisterRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (_registeredUsers.containsKey(event.email)) {
      emit(AuthFailure("User already exists"));
    } else {
      _registeredUsers[event.email] = event.password;
      emit(AuthRegistered());
    }
  }
}