import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/widgets/card_add_orders.dart';
import 'package:purchase_request_manager/features/orders/feature/add/widgets/order_summary_box.dart';

class AddOrderForm extends StatefulWidget {
  final AddOrderState state;
  const AddOrderForm({super.key, required this.state});

  @override
  State<AddOrderForm> createState() => _AddOrderFormState();
}

class _AddOrderFormState extends State<AddOrderForm> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: (widget.state.products.isEmpty)
          ? const Center(child: Text('لا توجد منتجات متاحة'))
          : ListView(
              children: [
                // 1. مربع ملخص الطلب يظهر في الأعلى
                OrderSummaryBox(
                  items: widget.state.selectedItems,
                  totalPrice: widget.state.totalEstimatedPrice,
                  // استدعاء حدث الحذف والتقليل عند الضغط على الأيقونة
                  onRemove: (productId) {
                    context.read<AddOrderBloc>().add(
                      AddOrderEvent.removeProduct(productId),
                    );
                  },
                ),

                const Text(
                  "اختر المنتجات من الأقسام أدناه:",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 10),

                // 2. قائمة الأقسام والمنتجات المحدثة
                ...(widget.state.categories).map((category) {
                  bool isSelected =
                      widget.state.selectedCategoryId == category.id;
                  return CardAddOrders(
                    isSelected: isSelected,
                    categoryName: category.name,
                    filteredProducts: widget.state.filteredProducts,
                    onCategoryTap: () {
                      context.read<AddOrderBloc>().add(
                        AddOrderEvent.selectCategory(category),
                      );
                    },
                    onProductTap: (product) {
                      context.read<AddOrderBloc>().add(
                        AddOrderEvent.addOrUpdateProduct(product),
                      );
                    },
                  );
                }),
              ],
            ),
    );
  }
}
