import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AuthData authData;

  HomeBloc(this.authData) : super(const HomeState()) {
    on<_Logout>((event, emit) => _onLogout(emit));

    on<_ChangePage>((event, emit) => _onChangePage(event.index, emit));
  }

  Future<void> _onLogout(Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading()));

    final result = await authData.logout();

    result.fold(
      (failure) =>
          emit(state.copyWith(status: HomeStatus.failure(failure.message))),
      (_) => emit(state.copyWith(status: HomeStatus.success())),
    );
  }

  // ميثود الانتقال بين الصفحات
  void _onChangePage(int index, Emitter<HomeState> emit) {
    emit(state.copyWith(currentPage: index));
  }
}
