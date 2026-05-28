import 'dart:async';

import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/services/api_service.dart';
import 'package:fpdart/fpdart.dart';

class ProductsData {
  ApiService apiService;
  ProductsData(this.apiService);

  // // مجرى خاص بإشارات إضافة المنتجات الجديدة
  final _productAddedController = StreamController<void>.broadcast();
  Stream<void> get onProductAdded => _productAddedController.stream;

  // // مجرى خاص بإشارات حذف المنتجات
  final _productDeletedController = StreamController<void>.broadcast();
  Stream<void> get onProductDeleted => _productDeletedController.stream;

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

  Future<Either<Failure, ProductModel>> addProduct(
    String name,
    int price,
    int? categoryId,
    String unit,
    String minLimit,
  ) async {
    final result = await apiService.post(ApiEndpoints.productStore, {
      "category_id": categoryId?.toString(),
      "name": name,
      "price": price.toString(),
      "unit": unit,
      "min_limit": minLimit,
    });
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        _productAddedController.add(null);
        final raw = (data['data'] ?? "");
        final products = ProductModel.fromJson(raw as Map<String, dynamic>);
        return Right(products);
      },
    );
  }

  Future<Either<Failure, ProductModel>> editProducts(
    int id,
    String name,
    int price,
    int? categoryId,
    String unit,
    String minLimit,
  ) async {
    final result = await apiService.post(ApiEndpoints.productUpdate(id), {
      'name': name.trim(),
      'price': price.toString(),
      'category_id': categoryId?.toString(),
      'unit': unit.trim(),
      'min_limit': minLimit.trim(),
    });

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        _productAddedController.add(null);
        final raw = (data['data'] ?? "");
        final products = ProductModel.fromJson(raw as Map<String, dynamic>);
        return Right(products);
      },
    );
  }

  Future<Either<Failure, Map<String, dynamic>>> removeProduct(int id) async {
    final result = await apiService.delete(ApiEndpoints.productDelete(id));
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        _productDeletedController.add(null);
        return Right(data);
      },
    );
  }
}
