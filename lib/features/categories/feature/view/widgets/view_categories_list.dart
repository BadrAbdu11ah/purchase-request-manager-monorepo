import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/view/widgets/custom_card_category.dart';
import 'package:purchase_request_manager/model/category_model.dart';

class ViewCategoriesList extends StatelessWidget {
  final bool canAddProduct;
  final List<CategoryModel> categories;
  const ViewCategoriesList({
    super.key,
    required this.categories,
    required this.canAddProduct,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ViewCategoriesBloc>().add(
          const ViewCategoriesEvent.refresh(),
        );
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return CustomCardCategory(
            name: category.name,
            productsCount: category.productsCount,
            onEdit: () => Navigator.pushNamed(
              context,
              AppRoute.adminEditCategory,
              arguments: category,
            ),
            onDelete: () {
              context.read<ViewCategoriesBloc>().add(
                ViewCategoriesEvent.delete(id: category.id),
              );
            },
            canAddProduct: canAddProduct,
          );
        },
      ),
    );
  }
}
