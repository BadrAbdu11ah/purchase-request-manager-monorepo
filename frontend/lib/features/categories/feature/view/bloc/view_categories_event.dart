part of 'view_categories_bloc.dart';

@freezed
class ViewCategoriesEvent with _$ViewCategoriesEvent {
  const factory ViewCategoriesEvent.loadCategories() = _LoadCategories;
  const factory ViewCategoriesEvent.refresh() = _Refresh;
  const factory ViewCategoriesEvent.delete({required int id}) = _DeleteEvent;
}
