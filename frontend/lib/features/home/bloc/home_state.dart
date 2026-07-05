part of 'home_bloc.dart';

@freezed
class HomeStatus with _$HomeStatus {
  const factory HomeStatus.initial() = _Initial;

  const factory HomeStatus.loading() = _Loading;

  const factory HomeStatus.success() = _Success;

  const factory HomeStatus.failure(String errorMessage) = _Failure;
}

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(HomeStatus.initial()) HomeStatus status,
    @Default(0) int currentPage,
  }) = _HomeState;
}
