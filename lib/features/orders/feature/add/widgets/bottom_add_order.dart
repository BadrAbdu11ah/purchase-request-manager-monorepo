import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart';

class BottomAddOrder extends StatelessWidget {
  final bool active;
  final TextEditingController notesController;

  const BottomAddOrder({
    super.key,
    required this.notesController,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddOrderBloc, AddOrderState>(
      builder: (context, state) {
        final bool isSubmitting =
            state.status == const AddOrderStatus.loading() &&
            state.selectedItems.isNotEmpty;

        return Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 2,
                blurRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // حقل الملاحظات
              Container(
                decoration: BoxDecoration(
                  color: active ? Colors.grey[100] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: active ? Colors.blue.shade100 : Colors.grey.shade300,
                  ),
                ),
                child: TextField(
                  controller: notesController,
                  enabled: active,
                  decoration: const InputDecoration(
                    hintText: 'أضف ملاحظة للطلب (اختياري)',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // زر إرسال الطلب
              MaterialButton(
                height: 50,
                minWidth: double.infinity,
                color: active ? Colors.blue : Colors.grey,
                textColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onPressed: active
                    ? () {
                        context.read<AddOrderBloc>().add(
                          AddOrderEvent.sendOrder(notes: notesController.text),
                        );
                      }
                    : null,
                child: isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'إرسال الطلب',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
