import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/model/order/order_model.dart';
import 'package:purchase_request_manager/model/order/paginated_orders.dart';
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/services/api_service.dart';

class OrdersData {
  ApiService apiService;
  OrdersData(this.apiService);

  // // مجرى خاص بإشارات إضافة المنتجات الجديدة
  final _orderAddedController = StreamController<void>.broadcast();
  Stream<void> get onOrderAdded => _orderAddedController.stream;

  // // مجرى خاص بإشارات حذف المنتجات
  final _orderDeletedController = StreamController<void>.broadcast();
  Stream<void> get onOrderDeleted => _orderDeletedController.stream;

  Future<Either<Failure, PaginatedOrders>> getOrders(int page) async {
    final result = await apiService.get("${ApiEndpoints.orders}?page=$page");
    return result.fold((failure) => Left(failure), (response) {
      var paginationData = response['data'];
      List rawList = paginationData['data'] ?? [];
      final ordersList = rawList
          .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return Right(
        PaginatedOrders(
          orders: ordersList,
          currentPage: paginationData['current_page'],
          lastPage: paginationData['last_page'],
          total: paginationData['total'],
        ),
      );
    });
  }

  Future<Either<Failure, OrderModel>> getOrderDetails(int orderId) async {
    final result = await apiService.get(ApiEndpoints.orderById(orderId));
    return result.fold(
      (failure) => Left(failure),
      (data) =>
          Right(OrderModel.fromJson(data['data'] as Map<String, dynamic>)),
    );
  }

  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    final result = await apiService.get(ApiEndpoints.products);
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        final raw = (data['data'] ?? []) as List<dynamic>;
        final products = raw
            .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
            .toList();
        return Right(products);
      },
    );
  }

  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    final result = await apiService.get(ApiEndpoints.categories);
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        final raw = (data['data'] ?? []) as List<dynamic>;
        final categories = raw
            .map((item) => CategoryModel.fromJson(item as Map<String, dynamic>))
            .toList();
        return Right(categories);
      },
    );
  }

  Future<Either<Failure, void>> sendOrder(
    Map<String, dynamic> orderData,
  ) async {
    final result = await apiService.post(ApiEndpoints.storeOrder, orderData);
    return result.fold((failure) => Left(failure), (data) {
      _orderAddedController.add(null);
      return Right(null);
    });
  }

  Future<Either<Failure, void>> removeOrder(int orderId) async {
    final result = await apiService.delete(ApiEndpoints.orderDelete(orderId));
    return result.fold((failure) => Left(failure), (data) {
      _orderDeletedController.add(null);
      return Right(null);
    });
  }
}
