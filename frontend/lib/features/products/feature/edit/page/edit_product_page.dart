import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/products/feature/edit/bloc/edit_product_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/edit/widgets/edit_product_form.dart';
import 'package:purchase_request_manager/model/product_model.dart';

class EditProductPage extends StatefulWidget {
  final ProductModel product;
  const EditProductPage({super.key, required this.product});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController unitController;
  late TextEditingController minLimitController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    priceController = TextEditingController();
    unitController = TextEditingController();
    minLimitController = TextEditingController();

    context.read<EditProductBloc>().add(
      const EditProductEvent.loadCategories(),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    unitController.dispose();
    minLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة منتج')),
      body: BlocConsumer<EditProductBloc, EditProductState>(
        listener: (context, state) {
          state.status.maybeWhen(
            // 1. نجاح الإرسال -> نغلق الصفحة
            success: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إضافة المنتج بنجاح')),
              );
              Navigator.pop(context);
            },
            // 2. فشل الإرسال (submit) -> يظهر رسالة فقط ولا يدمر الـ Form
            failure: (errorMessage) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(errorMessage),
                  backgroundColor: Colors.redAccent,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.status.maybeWhen(
            loading: () => const AppLoadingWidget(),

            failureServer: (errorMessage) => AppErrorWidget(
              message: errorMessage,
              onRetry: () => context.read<EditProductBloc>().add(
                EditProductEvent.loadCategories(),
              ),
            ),

            orElse: () {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: EditProductForm(
                  nameController: nameController,
                  priceController: priceController,
                  unitController: unitController,
                  minLimitController: minLimitController,
                  state: state,
                  productId: widget.product.id,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
