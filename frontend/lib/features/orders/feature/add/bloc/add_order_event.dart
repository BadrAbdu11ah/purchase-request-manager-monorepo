part of 'add_order_bloc.dart';

@freezed
class AddOrderEvent with _$AddOrderEvent {
  const factory AddOrderEvent.loadData() = _LoadData;
  const factory AddOrderEvent.selectCategory(CategoryModel category) =
      _SelectCategory;
  const factory AddOrderEvent.addOrUpdateProduct(ProductModel product) =
      _AddOrUpdateProduct;
  const factory AddOrderEvent.removeProduct(int productId) = _RemoveProduct;
  const factory AddOrderEvent.sendOrder({required String? notes}) = _SendOrder;
}
