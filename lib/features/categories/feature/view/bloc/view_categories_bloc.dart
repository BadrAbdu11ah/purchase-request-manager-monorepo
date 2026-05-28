import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';

part 'view_categories_event.dart';
part 'view_categories_state.dart';
part 'view_categories_bloc.freezed.dart';

class ViewCategoriesBloc
    extends Bloc<ViewCategoriesEvent, ViewCategoriesState> {
  final CategoriesData categoriesData;
  final AuthData authData;
  StreamSubscription? _categoriesSubscription;

  ViewCategoriesBloc({required this.categoriesData, required this.authData})
    : super(const ViewCategoriesState.initial()) {
    //  استمع لصافرة الإضافة وحدّث الفيو
    _categoriesSubscription = categoriesData.onCategoryAdded.listen((_) {
      add(const ViewCategoriesEvent.refresh());
    });

    on<ViewCategoriesEvent>((event, emit) async {
      await event.when(
        loadCategories: () => _onLoadCategories(emit),
        refresh: () => _onLoadCategories(emit),
        delete: (id) => _onDelete(id, emit),
      );
    });
  }

  @override
  Future<void> close() {
    _categoriesSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadCategories(Emitter<ViewCategoriesState> emit) async {
    emit(const ViewCategoriesState.loading());
    final result = await categoriesData.getCategories();

    result.fold(
      (failure) => emit(ViewCategoriesState.failure(failure.message)),
      (data) => emit(ViewCategoriesState.success(categories: data)),
    );
  }

  Future<void> _onDelete(int id, Emitter<ViewCategoriesState> emit) async {
    if (state is _Success) {
      final oldSuccessState = state as _Success;

      final updatedList = oldSuccessState.categories
          .where((cat) => cat.id != id)
          .toList();

      emit(
        ViewCategoriesState.success(categories: updatedList, deleteMessage: ''),
      );

      final result = await categoriesData.removeCategory(id);

      result.fold(
        (failure) {
          emit(
            oldSuccessState.copyWith(
              deleteMessage: "فشل حذف الصنف: ${failure.message}",
            ),
          );
        },
        (_) {
          emit(
            ViewCategoriesState.success(
              categories: updatedList,
              deleteMessage: "تم حذف الصنف بنجاح",
            ),
          );
        },
      );
    }
  }
}
