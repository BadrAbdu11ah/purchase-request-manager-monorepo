part of 'view_products_bloc.dart';

@freezed
class ViewProductsState with _$ViewProductsState {
  const factory ViewProductsState.initial() = _Initial;
  const factory ViewProductsState.loading() = _Loading;

  const factory ViewProductsState.success({
    required List<ProductModel> products,
    @Default('') String deleteMessage,
  }) = _Success;

  const factory ViewProductsState.failure(String errorMessage) = _Failure;
}
