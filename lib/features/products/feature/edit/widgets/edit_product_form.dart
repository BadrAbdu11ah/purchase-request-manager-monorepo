import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/edit/bloc/edit_product_bloc.dart';
import 'package:purchase_request_manager/features/products/widgets/show_categories_bottom_sheet.dart';
import 'package:purchase_request_manager/model/category_model.dart';

class EditProductForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController unitController;
  final TextEditingController minLimitController;
  final EditProductState state;
  final int productId;

  const EditProductForm({
    super.key,
    required this.nameController,
    required this.priceController,
    required this.unitController,
    required this.minLimitController,
    required this.state,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'اسم المنتج',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: priceController,
          decoration: const InputDecoration(
            labelText: 'السعر',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 20),

        InkWell(
          onTap: () => showModalBottomSheet(
            context: context,
            builder: (_) => ShowCategoriesBottomSheet(
              categories: state.categories,
              onTap: (category) {
                context.read<EditProductBloc>().add(
                  EditProductEvent.selectCategory(category: category),
                );
                Navigator.pop(context);
              },
              onDelete: () {
                context.read<EditProductBloc>().add(
                  EditProductEvent.selectCategory(
                    category: CategoryModel.empty(),
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  state.selectedCategory.isEmpty
                      ? state.selectedCategory.name
                      : "اختر الصنف",
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: unitController,
          decoration: const InputDecoration(
            labelText: 'الوحدة',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: minLimitController,
          decoration: const InputDecoration(
            labelText: 'الحد الأدنى',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            context.read<EditProductBloc>().add(
              EditProductEvent.submit(
                id: productId,
                name: nameController.text,
                price: int.tryParse(priceController.text) ?? 0,
                unit: unitController.text,
                minLimit: minLimitController.text,
              ),
            );
          },
          child: const Text('إضافة'),
        ),
      ],
    );
  }
}
