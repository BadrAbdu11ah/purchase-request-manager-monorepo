import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/model/order/order_model.dart';

part 'view_orders_event.dart';
part 'view_orders_state.dart';
part 'view_orders_bloc.freezed.dart';

class ViewOrdersBloc extends Bloc<ViewOrdersEvent, ViewOrdersState> {
  final OrdersData ordersData;
  StreamSubscription? _ordersSubscription;

  ViewOrdersBloc(this.ordersData) : super(const ViewOrdersState()) {
    _ordersSubscription = ordersData.onOrderAdded.listen((_) {
      add(const ViewOrdersEvent.refresh());
    });

    on<ViewOrdersEvent>((event, emit) async {
      await event.when(
        loadOrders: () => _onLoadOrders(emit),
        refresh: () => _onRefresh(emit),
        delete: (id) => _onDelete(id, emit),
      );
    });
  }

  @override
  Future<void> close() {
    _ordersSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadOrders(Emitter<ViewOrdersState> emit) async {
    if (state.isPaginationLoading || state.isLastPage) return;

    if (state.currentPage == 1) {
      emit(state.copyWith(status: const ViewOrdersStatus.loading()));
    } else {
      emit(state.copyWith(isPaginationLoading: true));
    }

    var response = await ordersData.getOrders(state.currentPage);

    response.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ViewOrdersStatus.failure(failure.message),
            isPaginationLoading: false,
          ),
        );
      },
      (paginatedData) {
        // دمج القائمة القديمة مع المدخلات الجديدة من السيرفر
        final allOrders = state.currentPage == 1
            ? paginatedData.orders
            : [...state.orders, ...paginatedData.orders];

        emit(
          state.copyWith(
            status: const ViewOrdersStatus.success(),
            isPaginationLoading: false,
            orders: allOrders,
          ),
        );

        if (paginatedData.currentPage >= paginatedData.lastPage) {
          emit(state.copyWith(isLastPage: true));
        } else {
          emit(state.copyWith(currentPage: state.currentPage + 1));
        }
      },
    );
  }

  Future<void> _onRefresh(Emitter<ViewOrdersState> emit) async {
    emit(
      state.copyWith(
        currentPage: 1,
        isLastPage: false,
        isPaginationLoading: false,
      ),
    );
    await _onLoadOrders(emit);
  }

  Future<void> _onDelete(int id, Emitter<ViewOrdersState> emit) async {
    final currentState = state;

    final updatedList = currentState.orders
        .where((order) => order.id != id)
        .toList();
    emit(
      state.copyWith(orders: updatedList, deleteMessage: ''),
    ); // تصفير الرسالة القديمة أولاً

    final result = await ordersData.removeOrder(id);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            orders: currentState.orders,
            deleteMessage: "فشل حذف المنتج",
          ),
        );
      },
      (_) {
        emit(state.copyWith(deleteMessage: "تم حذف المنتج"));
      },
    );
  }
}
