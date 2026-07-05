import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/bloc/edit_category_bloc.dart';
import 'package:purchase_request_manager/model/category_model.dart';

class EditCategoryForm extends StatefulWidget {
  final bool isLoading;
  final TextEditingController nameController;
  final CategoryModel category;
  const EditCategoryForm({
    super.key,
    required this.nameController,
    required this.category,
    required this.isLoading,
  });

  @override
  State<EditCategoryForm> createState() => _EditCategoryFormState();
}

class _EditCategoryFormState extends State<EditCategoryForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return widget.isLoading
        ? AppLoadingWidget()
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: widget.nameController,
                    decoration: InputDecoration(labelText: 'اسم الصنف'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'يرجى إدخال اسم الصنف';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<EditCategoryBloc>().add(
                          EditCategoryEvent.submit(
                            id: widget.category.id,
                            name: widget.nameController.text,
                          ),
                        );
                      }
                    },
                    child: Text('إضافة'),
                  ),
                ],
              ),
            ),
          );
  }
}
