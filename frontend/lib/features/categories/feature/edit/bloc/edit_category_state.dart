part of 'edit_category_bloc.dart';

@freezed
class EditCategoryState with _$EditCategoryState {
  const factory EditCategoryState.initial() = _Initial;
  const factory EditCategoryState.loading() = _Loading;
  const factory EditCategoryState.success() = _Success;
  const factory EditCategoryState.failure(String errorMessage) = _Failure;
}
