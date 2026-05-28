import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/model/order/order_model.dart';

part 'order_details_event.dart';
part 'order_details_state.dart';
part 'order_details_bloc.freezed.dart';

class OrderDetailsBloc extends Bloc<OrderDetailsEvent, OrderDetailsState> {
  final OrdersData ordersData;
  OrderDetailsBloc(this.ordersData) : super(OrderDetailsState.initial()) {
    on<OrderDetailsEvent>((event, emit) async {
      await event.when(loadOrderDetails: (id) => _onLoadOrderDetails(id, emit));
    });
  }

  Future<void> _onLoadOrderDetails(
    int id,
    Emitter<OrderDetailsState> emit,
  ) async {
    emit(OrderDetailsState.loading());

    // قراءة المعرف من الـ event القادم من الواجهة
    final result = await ordersData.getOrderDetails(id);

    result.fold(
      (failure) => emit(OrderDetailsState.failure(failure.message)),
      (orderDetails) =>
          emit(OrderDetailsState.success(orderDetails: orderDetails)),
    );
  }
}
