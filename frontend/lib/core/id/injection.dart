import 'package:get_it/get_it.dart';
import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/features/categories/feature/add/bloc/add_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/bloc/edit_category_bloc.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/data/dashboard_data.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/details/bloc/order_details_bloc.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/features/products/feature/add/bloc/add_product_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/edit/bloc/edit_product_bloc.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/features/auth/login/bloc/login_bloc.dart';
import 'package:purchase_request_manager/features/auth/register/bloc/register_bloc.dart';
import 'package:purchase_request_manager/features/auth/splash/bloc/splash_bloc.dart';
import 'package:purchase_request_manager/features/home/bloc/home_bloc.dart';
import 'package:purchase_request_manager/services/api_service.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';

final sl = GetIt.instance; // sl تعني Service Locator

Future<void> init() async {
  // 1. Services (الأدوات الأساسية)
  sl.registerLazySingleton(() => ApiService(baseUrl: ApiEndpoints.baseUrl));

  // 2. Data Sources / Repositories
  // نمرر الـ ApiService الذي سجلناه بالأعلى
  sl.registerLazySingleton(() => AuthData(sl()));
  sl.registerLazySingleton(() => CategoriesData(sl()));
  sl.registerLazySingleton(() => DashboardData(sl()));
  sl.registerLazySingleton(() => OrdersData(sl()));
  sl.registerLazySingleton(() => ProductsData(sl()));

  // 3. Blocs
  // نستخدم factory لأننا نريد نسخة جديدة من الـ Bloc في كل مرة نفتح الصفحة

  // Auth Blocs
  // في ملف injection_container.dart
  sl.registerFactory(() => LoginBloc(sl<AuthData>()));
  sl.registerFactory(() => RegisterBloc(sl<AuthData>()));
  sl.registerFactory(() => SplashBloc(sl<AuthData>()));

  // home
  sl.registerFactory(() => HomeBloc(sl<AuthData>()));

  // Admin Blocs

  // - dashboard
  sl.registerFactory(
    () => DashboardBloc(
      dashboardData: sl<DashboardData>(),
      categoriesData: sl<CategoriesData>(),
      productsData: sl<ProductsData>(),
      ordersData: sl<OrdersData>(),
    ),
  );

  // - categories
  sl.registerFactory(
    () => ViewCategoriesBloc(
      categoriesData: sl<CategoriesData>(),
      authData: sl<AuthData>(),
    ),
  );
  sl.registerFactory(() => AddCategoryBloc(sl<CategoriesData>()));
  sl.registerFactory(() => EditCategoryBloc(sl<CategoriesData>()));

  // - orders
  sl.registerFactory(() => ViewOrdersBloc(sl<OrdersData>()));
  sl.registerFactory(() => OrderDetailsBloc(sl<OrdersData>()));

  sl.registerFactory(() => AddOrderBloc(sl<OrdersData>()));

  // sl.registerFactory(() => EditOrderBloc(sl<OrdersData>()));

  // - products
  sl.registerFactory(
    () => ViewProductsBloc(
      productsData: sl<ProductsData>(),
      authData: sl<AuthData>(),
    ),
  );
  sl.registerFactory(
    () => AddProductBloc(
      productsData: sl<ProductsData>(),
      categoriesData: sl<CategoriesData>(),
    ),
  );

  sl.registerFactory(
    () => EditProductBloc(
      productsData: sl<ProductsData>(),
      categoriesData: sl<CategoriesData>(),
    ),
  );
}
