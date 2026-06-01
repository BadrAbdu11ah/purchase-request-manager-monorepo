import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/view/widgets/custom_card_product.dart';
import 'package:purchase_request_manager/model/product_model.dart';

class ViewProductsList extends StatelessWidget {
  final List<ProductModel> products;
  final bool canAddProduct;
  const ViewProductsList({
    super.key,
    required this.products,
    required this.canAddProduct,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ViewProductsBloc>().add(ViewProductsEvent.refresh());
      },
      child: products.isEmpty
          ? const Center(
              child: Text('لا توجد منتجات', style: TextStyle(fontSize: 20)),
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return CustomCardProduct(
                  product: product,
                  onEdit: () {
                    Navigator.pushNamed(
                      context,
                      AppRoute.adminEditProduct,
                      arguments: product,
                    );
                  },
                  onDelete: () {
                    context.read<ViewProductsBloc>().add(
                      ViewProductsEvent.delete(id: product.id),
                    );
                  },
                  canAddProduct: canAddProduct,
                );
              },
            ),
    );
  }
}
