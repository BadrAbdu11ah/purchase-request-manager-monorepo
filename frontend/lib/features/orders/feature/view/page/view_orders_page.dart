import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/core/widgets/handling_data_view.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/view/widgets/view_orders_form.dart';

class ViewOrdersPage extends StatefulWidget {
  const ViewOrdersPage({super.key});

  @override
  State<ViewOrdersPage> createState() => _ViewOrdersPageState();
}

class _ViewOrdersPageState extends State<ViewOrdersPage> {
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        context.read<ViewOrdersBloc>().add(const ViewOrdersEvent.loadOrders());
      }
    });

    context.read<ViewOrdersBloc>().add(const ViewOrdersEvent.loadOrders());
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الطلبات')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoute.adminAddOrders),
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<ViewOrdersBloc, ViewOrdersState>(
        listener: (context, state) {
          if (state.deleteMessage.isNotEmpty) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.deleteMessage)));
          }
        },
        builder: (context, state) {
          return state.status.maybeWhen(
            loading: () => const AppLoadingWidget(),
            failure: (errorMessage) => AppErrorWidget(
              message: 'حدث خطأ: $errorMessage',
              onRetry: () => context.read<ViewOrdersBloc>().add(
                const ViewOrdersEvent.refresh(),
              ),
            ),
            orElse: () => ViewOrdersForm(
              state: state,
              scrollController: scrollController,
            ),
          );
        },
      ),
    );
  }
}
