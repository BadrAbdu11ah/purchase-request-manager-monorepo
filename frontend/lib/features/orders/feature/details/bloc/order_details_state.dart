part of 'order_details_bloc.dart';

@freezed
class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState.initial() = _Initial;
  const factory OrderDetailsState.loading() = _Loading;
  const factory OrderDetailsState.success({required OrderModel orderDetails}) =
      _Success;
  const factory OrderDetailsState.failure(String errorMessage) = _Failure;
}
