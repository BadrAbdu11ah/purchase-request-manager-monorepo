import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/widgets/add_order_form.dart';
import 'package:purchase_request_manager/features/orders/feature/add/widgets/bottom_add_order.dart';

class AddOrderPage extends StatefulWidget {
  const AddOrderPage({super.key});

  @override
  State<AddOrderPage> createState() => _AddOrderPageState();
}

class _AddOrderPageState extends State<AddOrderPage> {
  late final TextEditingController notesController;

  @override
  void initState() {
    super.initState();
    notesController = TextEditingController();
    context.read<AddOrderBloc>().add(const AddOrderEvent.loadData());
  }

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة طلب جديد')),
      bottomNavigationBar: BlocBuilder<AddOrderBloc, AddOrderState>(
        builder: (context, state) {
          final bool isCartValidAndNotLoading =
              state.selectedItems.isNotEmpty &&
              state.status != const AddOrderStatus.loading();

          return BottomAddOrder(
            notesController: notesController,
            active: isCartValidAndNotLoading,
          );
        },
      ),
      body: BlocConsumer<AddOrderBloc, AddOrderState>(
        listener: (context, state) {
          state.status.maybeWhen(
            success: () {
              notesController.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم إرسال الطلب بنجاح'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context);
            },
            failure: (errorMessage) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('خطأ: $errorMessage'),
                  backgroundColor: Colors.redAccent,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.status.maybeWhen(
            loading: () {
              // إذا كانت المنتجات محملة مسبقاً والسلة ممتلئة، لا تحجب الشاشة بالـ loading الكامل، بل دع الـ BottomAddOrder يتعامل معه
              if (state.products.isNotEmpty) {
                return AddOrderForm(state: state);
              }
              return AppLoadingWidget();
            },
            noData: () => AppEmptyWidget(text: "لا توجد منتجات"),
            serverFailure: (errorMessage) {
              return AppErrorWidget(
                message: errorMessage,
                onRetry: () {
                  context.read<AddOrderBloc>().add(
                    const AddOrderEvent.loadData(),
                  );
                },
              );
            },
            orElse: () => AddOrderForm(state: state),
          );
        },
      ),
    );
  }
}
