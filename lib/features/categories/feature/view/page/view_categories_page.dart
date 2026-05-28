import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/categories/feature/view/widgets/view_categories_list.dart';

class ViewCategoriesPage extends StatefulWidget {
  const ViewCategoriesPage({super.key});

  @override
  State<ViewCategoriesPage> createState() => _ViewCategoriesPageState();
}

class _ViewCategoriesPageState extends State<ViewCategoriesPage> {
  @override
  void initState() {
    super.initState();
    context.read<ViewCategoriesBloc>().add(
      const ViewCategoriesEvent.loadCategories(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool canAddProduct = context
        .read<ViewCategoriesBloc>()
        .authData
        .canManageInventory;
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الأصناف')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoute.adminAddCategory);
        },
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocConsumer<ViewCategoriesBloc, ViewCategoriesState>(
        listenWhen: (previous, current) => current.maybeWhen(
          success: (_, deleteMessage) => deleteMessage.isNotEmpty,
          orElse: () => false,
        ),
        listener: (context, state) {
          state.maybeWhen(
            success: (_, deleteMessage) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(deleteMessage),
                  backgroundColor: deleteMessage.contains('فشل')
                      ? Colors.red
                      : Colors.green,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const AppLoadingWidget(),
            failure: (message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<ViewCategoriesBloc>().add(
                const ViewCategoriesEvent.loadCategories(),
              ),
            ),
            success: (categories, _) {
              if (categories.isEmpty) {
                return const AppEmptyWidget(text: 'لا توجد أصناف حالياً');
              }

              return ViewCategoriesList(
                categories: categories,
                canAddProduct: canAddProduct,
              );
            },
          );
        },
      ),
    );
  }
}
