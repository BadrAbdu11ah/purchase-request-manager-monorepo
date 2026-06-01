import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/dashboard/data/dashboard_data.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/dashboard_model.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';
part 'dashboard_bloc.freezed.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardData dashboardData;
  final CategoriesData categoriesData;
  final ProductsData productsData;
  final OrdersData ordersData;
  final List<StreamSubscription> _subscriptions = [];

  DashboardBloc({
    required this.ordersData,
    required this.dashboardData,
    required this.categoriesData,
    required this.productsData,
  }) : super(const DashboardState.initial()) {
    // // استمع لصافرة الإضافة وحدّث الداشبورد
    _subscriptions.add(
      categoriesData.onCategoryAdded.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    _subscriptions.add(
      productsData.onProductAdded.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    _subscriptions.add(
      ordersData.onOrderAdded.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    // // استمع لصافرة الحذف وحدّث الداشبورد
    _subscriptions.add(
      categoriesData.onCategoryDeleted.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    _subscriptions.add(
      productsData.onProductDeleted.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    _subscriptions.add(
      ordersData.onOrderDeleted.listen((_) {
        add(const DashboardEvent.refresh());
      }),
    );

    on<DashboardEvent>((event, emit) async {
      await event.when(
        getData: () => _onGetDashboardData(emit),
        refresh: () => _onGetDashboardData(emit),
      );
    });
  }

  @override
  Future<void> close() {
    for (var sub in _subscriptions) {
      sub.cancel();
    }
    return super.close();
  }

  Future<void> _onGetDashboardData(Emitter<DashboardState> emit) async {
    emit(const DashboardState.loading());

    final response = await dashboardData.getDashboardData();

    response.fold(
      (failure) => emit(DashboardState.failure(failure.message)),
      (dashboardModel) => emit(DashboardState.success(dashboardModel)),
    );
  }
}
