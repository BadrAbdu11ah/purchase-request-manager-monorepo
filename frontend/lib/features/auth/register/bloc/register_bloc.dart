import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';

part 'register_event.dart';
part 'register_state.dart';
part 'register_bloc.freezed.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthData authData;
  RegisterBloc(this.authData) : super(const RegisterState.initial()) {
    on<RegisterEvent>((event, emit) async {
      await event.when(
        submitted: (name, email, password) async {
          emit(const RegisterState.loading());

          final result = await authData.register(
            name: name,
            email: email,
            password: password,
          );

          await result.fold(
            (failure) async => emit(RegisterState.failure(failure.message)),
            (_) async {
              final meState = await authData.me();
              meState.fold(
                (failure) => emit(RegisterState.failure(failure.message)),
                (_) => emit(const RegisterState.success()),
              );
            },
          );
        },
      );
    });
  }
}
