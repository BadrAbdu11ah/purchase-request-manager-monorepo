part of 'view_orders_bloc.dart';

@freezed
class ViewOrdersEvent with _$ViewOrdersEvent {
  const factory ViewOrdersEvent.loadOrders() = _LoadOrders;
  const factory ViewOrdersEvent.refresh() = _Refresh;
  const factory ViewOrdersEvent.delete(int id) = _DeleteEvent;
}
