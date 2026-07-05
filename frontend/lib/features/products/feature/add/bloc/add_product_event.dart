part of 'add_product_bloc.dart';

@freezed
class AddProductEvent with _$AddProductEvent {
  const factory AddProductEvent.loadCategories() = _LoadCategories;
  const factory AddProductEvent.selectCategory({
    required CategoryModel category,
  }) = _SelectCategory;
  const factory AddProductEvent.submit({
    required String name,
    required int price,
    required String unit,
    required String minLimit,
  }) = _Submit;
}
