import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';

part 'edit_product_event.dart';
part 'edit_product_state.dart';
part 'edit_product_bloc.freezed.dart';

class EditProductBloc extends Bloc<EditProductEvent, EditProductState> {
  final ProductsData productsData;
  final CategoriesData categoriesData;

  EditProductBloc({required this.productsData, required this.categoriesData})
    : super(const EditProductState()) {
    on<EditProductEvent>((event, emit) async {
      event.when(
        loadCategories: () => _onLoadCategories(emit),
        selectCategory: (category) => _onSelectCategory(category, emit),
        submit: (id, name, price, unit, minLimit) =>
            _onSubmit(id, name, price, unit, minLimit, emit),
      );
    });
  }
  // 1. جلب الأصناف عند فتح الصفحة
  Future<void> _onLoadCategories(Emitter<EditProductState> emit) async {
    emit(state.copyWith(status: const EditProductStatus.loading()));

    final result = await categoriesData.getCategories();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: EditProductStatus.failureServer(failure.message),
        ),
      ),
      (categories) => emit(
        state.copyWith(
          status: const EditProductStatus.initial(),
          categories: categories,
        ),
      ),
    );
  }

  void _onSelectCategory(
    CategoryModel category,
    Emitter<EditProductState> emit,
  ) {
    emit(state.copyWith(selectedCategory: category));
  }

  Future<void> _onSubmit(
    int id,
    String name,
    int price,
    String unit,
    String minLimit,
    Emitter<EditProductState> emit,
  ) async {
    emit(state.copyWith(status: const EditProductStatus.loading()));

    final result = await productsData.editProducts(
      id,
      name,
      price,
      state.selectedCategory.isEmpty ? null : state.selectedCategory.id,
      unit,
      minLimit,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(status: EditProductStatus.failure(failure.message)),
      ),
      (_) => emit(state.copyWith(status: const EditProductStatus.success())),
    );
  }
}
