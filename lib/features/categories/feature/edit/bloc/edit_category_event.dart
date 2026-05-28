part of 'edit_category_bloc.dart';

@freezed
class EditCategoryEvent with _$EditCategoryEvent {
  const factory EditCategoryEvent.submit({
    required int id,
    required String name,
  }) = _Submit;
}
