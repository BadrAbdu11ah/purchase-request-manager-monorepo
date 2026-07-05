import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/bloc/edit_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/widgets/edit_category_form.dart';
import 'package:purchase_request_manager/model/category_model.dart';

class EditCategoryPage extends StatefulWidget {
  final CategoryModel category;

  const EditCategoryPage({super.key, required this.category});

  @override
  State<EditCategoryPage> createState() => _EditCategoryPageState();
}

class _EditCategoryPageState extends State<EditCategoryPage> {
  late TextEditingController nameController;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.category.name);
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تعديل منتج")),
      body: BlocConsumer<EditCategoryBloc, EditCategoryState>(
        listener: (context, state) {
          state.maybeWhen(
            success: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("تم تعديل الصنف بنجاح")));
              Navigator.pop(context);
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return EditCategoryForm(
            nameController: nameController,
            category: widget.category,
            isLoading: state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            ),
          );
        },
      ),
    );
  }
}
