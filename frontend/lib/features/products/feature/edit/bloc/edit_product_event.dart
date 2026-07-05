part of 'edit_product_bloc.dart';

@freezed
class EditProductEvent with _$EditProductEvent {
  const factory EditProductEvent.loadCategories() = _LoadCategories;
  const factory EditProductEvent.selectCategory({
    required CategoryModel category,
  }) = _SelectCategory;
  const factory EditProductEvent.submit({
    required int id,
    required String name,
    required int price,
    required String unit,
    required String minLimit,
  }) = _Submit;
}
