import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchase_request_manager/constant/app_route.dart';
import 'package:purchase_request_manager/core/id/injection.dart';
import 'package:purchase_request_manager/features/categories/feature/add/bloc/add_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/add/page/add_category_page.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/bloc/edit_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/page/edit_category_page.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/view/page/view_categories_page.dart';
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/view/dashboard_view.dart';
import 'package:purchase_request_manager/features/home/bloc/home_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/add/page/add_order_page.dart';
import 'package:purchase_request_manager/features/orders/feature/details/bloc/order_details_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/details/page/order_details_page.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/view/page/view_orders_page.dart';
import 'package:purchase_request_manager/features/products/feature/add/bloc/add_product_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/add/page/add_product_page.dart';
import 'package:purchase_request_manager/features/products/feature/edit/bloc/edit_product_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/edit/page/edit_product_page.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/view/page/view_products_page.dart';
import 'package:purchase_request_manager/features/auth/login/bloc/login_bloc.dart';
import 'package:purchase_request_manager/features/auth/login/view/login_view.dart';
import 'package:purchase_request_manager/features/auth/register/bloc/register_bloc.dart';
import 'package:purchase_request_manager/features/auth/register/view/register_view.dart';
import 'package:purchase_request_manager/features/auth/splash/bloc/splash_bloc.dart';
import 'package:purchase_request_manager/features/auth/splash/view/splash_view.dart';
import 'package:purchase_request_manager/features/home/page/home_page.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/model/product_model.dart';

class AppRouter {
  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoute.splash:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                sl<SplashBloc>()..add(SplashEvent.checkSession()),
            child: const SplashView(),
          ),
        );
      case AppRoute.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<HomeBloc>(),
            child: const HomePage(),
          ),
        );
      case AppRoute.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<LoginBloc>(),
            child: const LoginView(),
          ),
        );
      case AppRoute.register:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<RegisterBloc>(),
            child: const RegisterView(),
          ),
        );
      case AppRoute.adminDashboard:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<DashboardBloc>(),
            child: const DashboardView(),
          ),
        );
      case AppRoute.adminCategoriesView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<ViewCategoriesBloc>(),
            child: const ViewCategoriesPage(),
          ),
        );
      case AppRoute.adminAddCategory:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<AddCategoryBloc>(),
            child: const AddCategoryPage(),
          ),
        );
      case AppRoute.adminEditCategory:
        final category = settings.arguments as CategoryModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<EditCategoryBloc>(),
            child: EditCategoryPage(category: category),
          ),
        );
      case AppRoute.adminProductsView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<ViewProductsBloc>(),
            child: const ViewProductsPage(),
          ),
        );
      case AppRoute.adminAddProduct:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<AddProductBloc>(),
            child: const AddProductPage(),
          ),
        );
      case AppRoute.adminEditProduct:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<EditProductBloc>(),
            child: EditProductPage(product: product),
          ),
        );
      case AppRoute.adminOrdersView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<ViewOrdersBloc>(),
            child: const ViewOrdersPage(),
          ),
        );
      case AppRoute.adminOrderDetails:
        final orderId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<OrderDetailsBloc>(),
            child: OrderDetailsPage(orderId: orderId),
          ),
        );
      case AppRoute.adminAddOrders:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<AddOrderBloc>(),
            child: AddOrderPage(),
          ),
        );
      default:
        return null;
    }
  }
}
