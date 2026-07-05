import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/core/id/injection.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/view/page/view_categories_page.dart';
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/view/dashboard_view.dart';
import 'package:purchase_request_manager/features/home/bloc/home_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/view/page/view_orders_page.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/view/page/view_products_page.dart';

// استيراد الصفحات المشتركة لديك
// import 'package:purchase_request_manager/features/dashboard/dashboard_page.dart';
// import 'package:purchase_request_manager/features/products/products_page.dart';
// import 'package:purchase_request_manager/features/categories/categories_page.dart';
// import 'package:purchase_request_manager/features/orders/orders_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب الصلاحية من الـ authData الممررة للـ Bloc
    final bool isStoreKeeper = context
        .read<HomeBloc>()
        .authData
        .canManageInventory;

    // 1. تحديد قائمة الصفحات بناءً على الدور مع حقن الـ Blocs الخاصة بها
    final List<Widget> pages = isStoreKeeper
        ? [
            BlocProvider(
              create: (context) => sl<DashboardBloc>(),
              child: const Center(
                child: DashboardView(),
              ), // DashboardView() بعد ربطها
            ),
            BlocProvider(
              create: (context) => sl<ViewProductsBloc>(),
              child: const ViewProductsPage(),
            ),
            BlocProvider(
              create: (context) => sl<ViewCategoriesBloc>(),
              child: const Center(
                child: ViewCategoriesPage(),
              ), // ViewCategoriesPage()
            ),
            BlocProvider(
              create: (context) => sl<ViewOrdersBloc>(),
              child: const Center(child: ViewOrdersPage()), // ViewOrdersPage()
            ),
          ]
        : [
            BlocProvider(
              create: (context) => sl<DashboardBloc>(),
              child: DashboardView(),
            ),
            BlocProvider(
              create: (context) => sl<ViewProductsBloc>(),
              child: const ViewProductsPage(),
            ),
            BlocProvider(
              create: (context) => sl<ViewOrdersBloc>(),
              child: ViewOrdersPage(),
            ),
          ];
    // 2. تحديد عناوين الـ AppBar متطابقة مع الصفحات
    final List<String> titles = isStoreKeeper
        ? ['الرئيسية', 'المنتجات', 'الأقسام', 'الطلبات']
        : ['الإحصائيات', 'المنتجات', 'الطلبات'];

    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        state.status.maybeWhen(
          success: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoute.login,
              (route) => false,
            );
          },
          failure: (errorMessage) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: Colors.redAccent,
              ),
            );
          },
          orElse: () {},
        );
      },
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final int currentIndex = state.currentPage;

          return Scaffold(
            appBar: AppBar(
              title: Text(
                titles[currentIndex],
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.teal,
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout_outlined),
                  onPressed: () =>
                      context.read<HomeBloc>().add(const HomeEvent.logout()),
                ),
              ],
            ),

            // عرض الصفحة الحالية من القائمة المحددة بالدور
            body: state.status.maybeWhen(
              loading: () => const Center(
                child: CircularProgressIndicator(color: Colors.teal),
              ),
              orElse: () => pages[currentIndex],
            ),

            // شريط التنقل السفلي الديناميكي
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) {
                context.read<HomeBloc>().add(
                  HomeEvent.changePage(index: index),
                );
              },
              selectedItemColor: Colors.teal,
              unselectedItemColor: Colors.grey,
              type: BottomNavigationBarType.fixed,
              items: isStoreKeeper
                  ? const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.dashboard),
                        label: "الرئيسية",
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.inventory),
                        label: "المنتجات",
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.category),
                        label: "الأقسام",
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.local_shipping),
                        label: "الطلبات",
                      ),
                    ]
                  : const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.analytics),
                        label: "الإحصائيات",
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.inventory),
                        label: "المنتجات",
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.shopping_cart),
                        label: "الطلبات",
                      ),
                    ],
            ),
          );
        },
      ),
    );
  }
}
