import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/widgets/custom_card_count.dart';
import 'package:purchase_request_manager/features/dashboard/widgets/custom_card_management.dart';
import 'package:purchase_request_manager/model/dashboard_model.dart';

class DashboardForm extends StatelessWidget {
  final DashboardModel dashboardModel;
  const DashboardForm({super.key, required this.dashboardModel});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DashboardBloc>().add(RefreshDashboardEvent());
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  CustomCardCount(
                    length: dashboardModel.totalProducts ?? 0,
                    title: "Products",
                  ),
                  CustomCardCount(
                    length: dashboardModel.totalCategories ?? 0,
                    title: "Categories",
                  ),
                  CustomCardCount(
                    length: dashboardModel.totalOrders ?? 0,
                    title: "Orders",
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              CustomCardManagement(
                onTap: () =>
                    Navigator.pushNamed(context, AppRoute.adminCategoriesView),
                title: 'Categories Management',
                icon: Icons.category,
              ),
              CustomCardManagement(
                onTap: () =>
                    Navigator.pushNamed(context, AppRoute.adminProductsView),
                title: 'Products Management',
                icon: Icons.shopping_bag,
              ),
              CustomCardManagement(
                onTap: () =>
                    Navigator.pushNamed(context, AppRoute.adminOrdersView),
                title: 'Orders Management',
                icon: Icons.list_alt,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
