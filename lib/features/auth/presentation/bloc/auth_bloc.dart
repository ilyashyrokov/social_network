import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositiories/auth_repository.dart';
import '../../data/auth_queries.graphql.graphql.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<AuthCheckStatusRequested>((event, emit) async {
      final token = await repository.getToken();
      if (token != null) {
        final user = await repository.getCurrentUser();
        emit(AuthAuthenticated(token, user: user));
      } else {
        emit(AuthUnauthenticated());
      }
    });

    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final token = await repository.login(event.email, event.password);
        if (token != null) {
          final user = await repository.getCurrentUser();
          emit(AuthAuthenticated(token, user: user));
        } else {
          emit(AuthUnauthenticated());
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<AuthRegistrationRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final token = await repository.signUp(
          email: event.email,
          password: event.password,
          passwordConfirm: event.passwordConfirm,
        );
        if (token != null) {
          final user = await repository.getCurrentUser();
          emit(AuthAuthenticated(token, user: user));
        } else {
          emit(AuthUnauthenticated());
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      await repository.logout();
      emit(AuthUnauthenticated());
    });

    on<AuthUserUpdated>((event, emit) {
      if (state is AuthAuthenticated) {
        final currentState = state as AuthAuthenticated;
        emit(AuthAuthenticated(currentState.token, user: event.user));
      }
    });
  }
}
