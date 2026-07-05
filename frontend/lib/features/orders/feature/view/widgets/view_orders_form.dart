import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/features/orders/feature/add/widgets/card_orders.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart';
import 'package:purchase_request_manager/model/order/order_model.dart';

class ViewOrdersForm extends StatelessWidget {
  final ViewOrdersState state;
  final ScrollController scrollController;

  const ViewOrdersForm({
    super.key,
    required this.state,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    if (state.orders.isEmpty) {
      return const Center(
        child: Text('لا توجد طلبات', style: TextStyle(fontSize: 20)),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<ViewOrdersBloc>().add(const ViewOrdersEvent.refresh());
      },
      child: ListView.builder(
        controller: scrollController,
        itemCount: state.orders.length + (state.isPaginationLoading ? 1 : 0),
        itemBuilder: (context, index) {
          // التحقق من الاندكس قبل جلب الموديل لعدم حدوث اختلال مصفوفة
          if (index < state.orders.length) {
            OrderModel order = state.orders[index];
            return OrderCard(
              orderModel: order,
              onDelete: () {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.info,
                  animType: AnimType.rightSlide,
                  title: 'تأكيد الحذف',
                  desc: 'هل أنت متأكد أنك تريد حذف هذا الطلب؟',
                  btnOkOnPress: () {
                    context.read<ViewOrdersBloc>().add(
                      ViewOrdersEvent.delete(id: order.id),
                    );
                  },
                ).show();
              },
              onCardTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoute.adminOrderDetails,
                  arguments: order.id,
                );
              },
            );
          } else {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      ),
    );
  }
}
