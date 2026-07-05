import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';

part 'edit_category_event.dart';
part 'edit_category_state.dart';
part 'edit_category_bloc.freezed.dart';

class EditCategoryBloc extends Bloc<EditCategoryEvent, EditCategoryState> {
  final CategoriesData categoriesData;
  EditCategoryBloc(this.categoriesData)
    : super(const EditCategoryState.initial()) {
    on<EditCategoryEvent>((event, emit) async {
      await event.when(
        submit: (id, name) async {
          emit(EditCategoryState.loading());

          final result = await categoriesData.editCategories(id, name);

          result.fold(
            (failure) => emit(EditCategoryState.failure(failure.message)),
            (_) {
              emit(EditCategoryState.success());
            },
          );
        },
      );
    });
  }
}
