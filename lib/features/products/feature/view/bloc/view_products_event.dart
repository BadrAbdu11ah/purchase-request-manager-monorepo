part of 'view_products_bloc.dart';

@freezed
class ViewProductsEvent with _$ViewProductsEvent {
  const factory ViewProductsEvent.loadProducts() = _LoadProducts;
  const factory ViewProductsEvent.refresh() = _Refresh;
  const factory ViewProductsEvent.delete({required int id}) = _DeleteEvent;
}
