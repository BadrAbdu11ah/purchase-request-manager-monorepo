import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';

part 'add_product_event.dart';
part 'add_product_state.dart';
part 'add_product_bloc.freezed.dart';

class AddProductBloc extends Bloc<AddProductEvent, AddProductState> {
  final ProductsData productsData;
  final CategoriesData categoriesData;

  AddProductBloc({required this.productsData, required this.categoriesData})
    : super(const AddProductState()) {
    on<_LoadCategories>((event, emit) => _onLoadCategories(emit));

    on<_SelectCategory>(
      (event, emit) => _onSelectCategory(event.category, emit),
    );

    on<_Submit>(
      (event, emit) =>
          _onSubmit(event.name, event.price, event.unit, event.minLimit, emit),
    );
  }

  // 1. جلب الأصناف عند فتح الصفحة
  Future<void> _onLoadCategories(Emitter<AddProductState> emit) async {
    print("=======================================================");
    print("started Load Categories");
    emit(state.copyWith(status: const AddProductStatus.loading()));

    final result = await categoriesData.getCategories();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AddProductStatus.failureServer(failure.message)),
      ),
      (categories) => emit(
        state.copyWith(
          status: const AddProductStatus.initial(),
          categories: categories,
        ),
      ),
    );
  }

  void _onSelectCategory(
    CategoryModel category,
    Emitter<AddProductState> emit,
  ) {
    emit(state.copyWith(selectedCategory: category));
  }

  Future<void> _onSubmit(
    String name,
    int price,
    String unit,
    String minLimit,
    Emitter<AddProductState> emit,
  ) async {
    emit(state.copyWith(status: const AddProductStatus.loading()));

    final result = await productsData.addProduct(
      name,
      price,
      state.selectedCategory.isEmpty ? null : state.selectedCategory.id,
      unit,
      minLimit,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(status: AddProductStatus.failure(failure.message)),
      ),
      (_) => emit(state.copyWith(status: const AddProductStatus.success())),
    );
  }
}
