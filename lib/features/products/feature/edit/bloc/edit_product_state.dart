part of 'edit_product_bloc.dart';

@freezed
class EditProductStatus with _$EditProductStatus {
  const factory EditProductStatus.initial() = _Initial;
  const factory EditProductStatus.loading() = _Loading;
  const factory EditProductStatus.success() = _Success;
  const factory EditProductStatus.failureServer(String errorMessage) =
      _FailureServer;
  const factory EditProductStatus.failure(String errorMessage) = _Failure;
}

@freezed
class EditProductState with _$EditProductState {
  const factory EditProductState({
    @Default(EditProductStatus.initial()) EditProductStatus status,
    @Default([]) List<CategoryModel> categories,
    @Default(CategoryModel.empty()) CategoryModel selectedCategory,
  }) = _EditProductState;
}
