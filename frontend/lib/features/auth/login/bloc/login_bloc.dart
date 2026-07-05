import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthData authData;

  LoginBloc(this.authData) : super(const LoginState.initial()) {
    on<LoginEvent>((event, emit) async {
      await event.when(
        submitted: (email, password) async {
          emit(const LoginState.loading());

          final result = await authData.login(email: email, password: password);

          await result.fold(
            (failure) async => emit(LoginState.failure(failure.message)),
            (_) async {
              final meState = await authData.me();
              meState.fold(
                (failure) => emit(LoginState.failure(failure.message)),
                (_) => emit(const LoginState.success()),
              );
            },
          );
        },
      );
    });
  }
}
