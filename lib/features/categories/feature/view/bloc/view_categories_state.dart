part of 'view_categories_bloc.dart';

@freezed
class ViewCategoriesState with _$ViewCategoriesState {
  const factory ViewCategoriesState.initial() = _Initial;
  const factory ViewCategoriesState.loading() = _Loading;

  const factory ViewCategoriesState.success({
    required List<CategoryModel> categories,
    @Default('') String deleteMessage,
  }) = _Success;

  const factory ViewCategoriesState.failure(String errorMessage) = _Failure;
}
