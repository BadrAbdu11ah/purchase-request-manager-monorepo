import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/orders/feature/details/bloc/order_details_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/details/widgets/order_details_form.dart';

class OrderDetailsPage extends StatefulWidget {
  final int orderId;
  const OrderDetailsPage({super.key, required this.orderId});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrderDetailsBloc>().add(
      OrderDetailsEvent.loadOrderDetails(id: widget.orderId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الطلب')),
      body: BlocBuilder<OrderDetailsBloc, OrderDetailsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => AppLoadingWidget(),
            failure: (errorMessage) => AppErrorWidget(
              message: errorMessage,
              onRetry: () => context.read<OrderDetailsBloc>().add(
                OrderDetailsEvent.loadOrderDetails(id: widget.orderId),
              ),
            ),
            success: (orderDetails) =>
                OrderDetailsForm(orderDetails: orderDetails),
          );
        },
      ),
    );
  }
}
