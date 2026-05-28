import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/model/product_model.dart';

part 'add_order_event.dart';
part 'add_order_state.dart';
part 'add_order_bloc.freezed.dart';

class AddOrderBloc extends Bloc<AddOrderEvent, AddOrderState> {
  final OrdersData ordersData;

  AddOrderBloc(this.ordersData) : super(const AddOrderState()) {
    on<_LoadData>((event, emit) => _onLoadData(emit));

    on<_SelectCategory>(
      (event, emit) => _onSelectCategory(event.category, emit),
    );

    on<_AddOrUpdateProduct>(
      (event, emit) => _onAddOrUpdateProduct(event.product, emit),
    );

    on<_RemoveProduct>(
      (event, emit) => _onRemoveProduct(event.productId, emit),
    );

    on<_SendOrder>((event, emit) => _onSendOrder(event.notes, emit));
  }

  Future<void> _onLoadData(Emitter<AddOrderState> emit) async {
    emit(state.copyWith(status: const AddOrderStatus.loading()));

    final productsResult = await ordersData.getProducts();

    await productsResult.fold(
      (failure) async => emit(
        state.copyWith(status: AddOrderStatus.serverFailure(failure.message)),
      ),
      (productsData) async {
        if (productsData.isEmpty) {
          emit(
            state.copyWith(
              products: [],
              filteredProducts: [],
              status: const AddOrderStatus.noData(),
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            products: productsData,
            filteredProducts: [],
            selectedCategoryId: 0,
          ),
        );

        final categoriesResult = await ordersData.getCategories();

        categoriesResult.fold(
          (failure) => emit(
            state.copyWith(status: AddOrderStatus.failure(failure.message)),
          ),
          (categoriesData) {
            List<CategoryModel> updatedCategories = List.from(categoriesData);
            if (!updatedCategories.any((element) => element.id == -1)) {
              updatedCategories.add(CategoryModel(id: -1, name: "بدون تصنيف"));
            }
            emit(
              state.copyWith(
                categories: updatedCategories,
                status: const AddOrderStatus.initial(),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _onSelectCategory(
    CategoryModel category,
    Emitter<AddOrderState> emit,
  ) async {
    if (state.selectedCategoryId == category.id) {
      emit(
        state.copyWith(
          selectedCategoryId: 0,
          filteredProducts: [],
          status: const AddOrderStatus.initial(),
        ),
      );
    } else {
      final int targetCategoryId = category.id;
      List<ProductModel> filtered;

      if (targetCategoryId == -1) {
        filtered = state.products.where((p) => p.categoryId == 0).toList();
      } else {
        filtered = state.products
            .where((p) => p.categoryId == targetCategoryId)
            .toList();
      }

      emit(
        state.copyWith(
          selectedCategoryId: targetCategoryId,
          filteredProducts: filtered,
          status: const AddOrderStatus.initial(),
        ),
      );
    }
  }

  Future<void> _onAddOrUpdateProduct(
    ProductModel product,
    Emitter<AddOrderState> emit,
  ) async {
    List<Map<String, dynamic>> updatedItems = List.from(
      state.selectedItems,
    ).map((item) => Map<String, dynamic>.from(item)).toList();

    int index = updatedItems.indexWhere(
      (item) => item['product_id'] == product.id,
    );

    if (index != -1) {
      updatedItems[index]['quantity'] += 1;
    } else {
      updatedItems.add({
        'product_id': product.id,
        'productName': product.name,
        'price': product.price,
        'quantity': 1,
      });
    }

    double total = 0;
    for (var item in updatedItems) {
      total += (item['price'] * item['quantity']);
    }

    emit(
      state.copyWith(
        selectedItems: updatedItems,
        totalEstimatedPrice: total,
        status: const AddOrderStatus.initial(),
      ),
    );
  }

  Future<void> _onRemoveProduct(
    int productId,
    Emitter<AddOrderState> emit,
  ) async {
    if (state.selectedItems.isEmpty) return;

    List<Map<String, dynamic>> updatedItems = List.from(
      state.selectedItems,
    ).map((item) => Map<String, dynamic>.from(item)).toList();

    int index = updatedItems.indexWhere(
      (item) => item['product_id'] == productId,
    );

    if (index != -1) {
      if (updatedItems[index]['quantity'] > 1) {
        updatedItems[index]['quantity'] -= 1;
      } else {
        updatedItems.removeAt(index);
      }

      double total = 0;
      for (var item in updatedItems) {
        total += (item['price'] * item['quantity']);
      }

      emit(
        state.copyWith(
          selectedItems: updatedItems,
          totalEstimatedPrice: total,
          status: const AddOrderStatus.initial(),
        ),
      );
    }
  }

  Future<void> _onSendOrder(String? notes, Emitter<AddOrderState> emit) async {
    if (state.selectedItems.isEmpty) {
      emit(
        state.copyWith(status: const AddOrderStatus.failure("لا توجد بيانات")),
      );
      return;
    }

    emit(state.copyWith(status: const AddOrderStatus.loading()));

    List<Map<String, dynamic>> orderItems = state.selectedItems.map((item) {
      return {'product_id': item['product_id'], 'quantity': item['quantity']};
    }).toList();

    final result = await ordersData.sendOrder({
      'items': orderItems,
      'notes': notes?.trim().isEmpty ?? true ? null : notes,
    });

    result.fold(
      (failure) {
        emit(state.copyWith(status: AddOrderStatus.failure(failure.message)));
      },
      (response) {
        emit(
          state.copyWith(
            selectedItems: [],
            totalEstimatedPrice: 0,
            status: const AddOrderStatus.success(),
          ),
        );
      },
    );
  }
}
