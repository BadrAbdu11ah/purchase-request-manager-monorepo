import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';

part 'add_category_event.dart';
part 'add_category_state.dart';
part 'add_category_bloc.freezed.dart';

class AddCategoryBloc extends Bloc<AddCategoryEvent, AddCategoryState> {
  final CategoriesData categoriesData;
  AddCategoryBloc(this.categoriesData)
    : super(const AddCategoryState.initial()) {
    on<AddCategoryEvent>((event, emit) async {
      await event.when(
        submit: (name) async {
          emit(AddCategoryState.loading());

          final result = await categoriesData.addCategories(name);

          result.fold(
            (failure) => emit(AddCategoryState.failure(failure.message)),
            (_) {
              emit(AddCategoryState.success());
            },
          );
        },
      );
    });
  }
}
