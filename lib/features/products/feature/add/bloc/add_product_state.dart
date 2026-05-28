part of 'add_product_bloc.dart';

// 1. تحديد حالات العملية الفرعية (تحميل، نجاح، خطأ)
@freezed
class AddProductStatus with _$AddProductStatus {
  const factory AddProductStatus.initial() = _Initial;
  const factory AddProductStatus.loading() = _Loading;
  const factory AddProductStatus.success() = _Success;
  const factory AddProductStatus.failureServer(String errorMessage) =
      _FailureServer;
  const factory AddProductStatus.failure(String errorMessage) = _Failure;
}

// 2. الحالة الرئيسية للـ Bloc والتي تحتفظ بالبيانات طوال فترة حياة الصفحة
@freezed
class AddProductState with _$AddProductState {
  const factory AddProductState({
    @Default(AddProductStatus.initial()) AddProductStatus status,
    @Default([]) List<CategoryModel> categories,
    @Default(CategoryModel.empty()) CategoryModel selectedCategory,
  }) = _AddProductState;
}
