part of 'add_order_bloc.dart';

@freezed
class AddOrderStatus with _$AddOrderStatus {
  const factory AddOrderStatus.initial() = _Initial;
  const factory AddOrderStatus.loading() = _Loading;
  const factory AddOrderStatus.success() = _Success;
  const factory AddOrderStatus.noData() = _NoData;
  const factory AddOrderStatus.serverFailure(String errorMessage) =
      _ServerFailure;
  const factory AddOrderStatus.failure(String errorMessage) = _Failure;
}

@freezed
class AddOrderState with _$AddOrderState {
  const factory AddOrderState({
    @Default(AddOrderStatus.initial()) AddOrderStatus status,
    @Default([]) List<ProductModel> products,
    @Default([]) List<CategoryModel> categories,
    @Default(0) int selectedCategoryId,
    @Default([]) List<ProductModel> filteredProducts,

    // قائمة لتخزين المنتجات المختارة للطلب
    @Default([]) List<Map<String, dynamic>> selectedItems,
    // إجمالي السعر التقديري بالريال السعودي
    @Default(0.0) double totalEstimatedPrice,
  }) = _AddOrderState;
}
