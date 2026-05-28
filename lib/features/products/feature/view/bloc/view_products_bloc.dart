import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/product_model.dart';

part 'view_products_event.dart';
part 'view_products_state.dart';
part 'view_products_bloc.freezed.dart';

class ViewProductsBloc extends Bloc<ViewProductsEvent, ViewProductsState> {
  final ProductsData productsData;
  final AuthData authData;
  StreamSubscription? _productsSubscription;

  ViewProductsBloc({required this.productsData, required this.authData})
    : super(_Initial()) {
    //  استمع لصافرة الإضافة وحدّث الفيو
    _productsSubscription = productsData.onProductAdded.listen((_) {
      add(const ViewProductsEvent.refresh());
    });

    on<ViewProductsEvent>((event, emit) async {
      await event.when(
        loadProducts: () => _onLoadProducts(emit),
        refresh: () => _onLoadProducts(emit),
        delete: (id) => _onDelete(id, emit),
      );
    });
  }

  @override
  Future<void> close() {
    _productsSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadProducts(Emitter<ViewProductsState> emit) async {
    emit(ViewProductsState.loading());

    final result = await productsData.getProducts();

    result.fold(
      (failure) => emit(ViewProductsState.failure(failure.message)),
      (productModel) => emit(ViewProductsState.success(products: productModel)),
    );
  }

  Future<void> _onDelete(int id, Emitter<ViewProductsState> emit) async {
    if (state is _Success) {
      final oldSuccessState = state as _Success;

      final updatedList = oldSuccessState.products
          .where((cat) => cat.id != id)
          .toList();

      emit(ViewProductsState.success(products: updatedList, deleteMessage: ''));

      final result = await productsData.removeProduct(id);

      result.fold(
        (failure) {
          emit(
            oldSuccessState.copyWith(
              deleteMessage: "فشل حذف المنتج: ${failure.message}",
            ),
          );
        },
        (_) {
          emit(
            ViewProductsState.success(
              products: updatedList,
              deleteMessage: "تم حذف المنتج بنجاح",
            ),
          );
        },
      );
    }
  }
}
