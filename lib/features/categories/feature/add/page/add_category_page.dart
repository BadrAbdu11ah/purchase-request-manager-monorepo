import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/add/bloc/add_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/add/widgets/add_category_form.dart';

class AddCategoryPage extends StatefulWidget {
  const AddCategoryPage({super.key});

  @override
  State<AddCategoryPage> createState() => _AddCategoryPageState();
}

class _AddCategoryPageState extends State<AddCategoryPage> {
  late TextEditingController nameController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إضافة الصنف")),
      body: BlocConsumer<AddCategoryBloc, AddCategoryState>(
        listener: (context, state) {
          state.maybeWhen(
            success: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إضافة الصنف بنجاح')),
              );

              Navigator.pop(context);
            },
            failure: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.redAccent,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return AddCategoryForm(
            isLoading: state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            ),
            nameController: nameController,
          );
        },
      ),
    );
  }
}
