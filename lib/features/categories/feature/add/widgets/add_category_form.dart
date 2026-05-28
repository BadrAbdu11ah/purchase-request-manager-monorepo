import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/categories/feature/add/bloc/add_category_bloc.dart';

class AddCategoryForm extends StatefulWidget {
  final bool isLoading;
  final TextEditingController nameController;
  const AddCategoryForm({
    super.key,
    required this.nameController,
    required this.isLoading,
  });

  @override
  State<AddCategoryForm> createState() => _AddCategoryFormState();
}

class _AddCategoryFormState extends State<AddCategoryForm> {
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
                        context.read<AddCategoryBloc>().add(
                          AddCategoryEvent.submit(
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
