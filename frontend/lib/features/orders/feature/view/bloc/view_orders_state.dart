part of 'view_orders_bloc.dart';

@freezed
class ViewOrdersStatus with _$ViewOrdersStatus {
  const factory ViewOrdersStatus.initial() = _Initial;
  const factory ViewOrdersStatus.loading() = _Loading;

  const factory ViewOrdersStatus.success() = _Success;

  const factory ViewOrdersStatus.failure(String errorMessage) = _Failure;
}

@freezed
class ViewOrdersState with _$ViewOrdersState {
  const factory ViewOrdersState({
    @Default(ViewOrdersStatus.initial()) ViewOrdersStatus status,
    @Default([]) List<OrderModel> orders,
    @Default(1) int currentPage,
    @Default(false) bool isLastPage,
    @Default(false) bool isPaginationLoading,
    @Default('') String deleteMessage,
  }) = _ViewOrdersState;
}
