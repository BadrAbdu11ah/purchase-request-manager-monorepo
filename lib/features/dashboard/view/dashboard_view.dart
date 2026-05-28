import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/widgets/dashboard_form.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(const DashboardEvent.getData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المنتجات والأصناف والطلبات')),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            failure: (error) => Center(child: Text('حدث خطأ: $error')),
            success: (dashboardModel) {
              return DashboardForm(dashboardModel: dashboardModel);
            },
          );
        },
      ),
    );
  }
}
