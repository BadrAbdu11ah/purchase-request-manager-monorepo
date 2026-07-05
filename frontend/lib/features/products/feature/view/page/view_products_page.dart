import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/view/widgets/view_products_list.dart';

class ViewProductsPage extends StatefulWidget {
  const ViewProductsPage({super.key});

  @override
  State<ViewProductsPage> createState() => _ViewProductsPageState();
}

class _ViewProductsPageState extends State<ViewProductsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ViewProductsBloc>().add(ViewProductsEvent.loadProducts());
  }

  @override
  Widget build(BuildContext context) {
    final bool canAddProduct = context
        .read<ViewProductsBloc>()
        .authData
        .canManageInventory;

    return Scaffold(
      floatingActionButton: canAddProduct
          ? FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoute.adminAddProduct);
              },
              child: const Icon(Icons.add),
            )
          : null,
      appBar: AppBar(title: const Text("إدارة المنتجات")),

      body: BlocConsumer<ViewProductsBloc, ViewProductsState>(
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
                  // إذا رأيت كملة "فشل" أجعل اللون أحمر وإلا أجعله أخضر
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
              onRetry: () => context.read<ViewProductsBloc>().add(
                const ViewProductsEvent.loadProducts(),
              ),
            ),
            success: (products, _) {
              if (products.isEmpty) {
                return const AppEmptyWidget(text: 'لا توجد منتجات حالياً');
              }

              return ViewProductsList(
                products: products,
                canAddProduct: canAddProduct,
              );
            },
          );
        },
      ),
    );
  }
}
