import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// استيراد ملفات مشروعك
import 'package:purchase_request_manager/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:purchase_request_manager/features/dashboard/data/dashboard_data.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/model/dashboard_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

// توليد النسخ الوهمية لجميع الاعتماديات المذكورة في الـ Bloc
@GenerateMocks([DashboardData, CategoriesData, ProductsData, OrdersData])
import 'dashboard_bloc_test.mocks.dart';

void main() {
  provideDummy<Either<Failure, DashboardModel>>(Right(DashboardModel()));
  // تعريف المتغيرات الوهمية
  late MockDashboardData mockDashboardData;
  late MockCategoriesData mockCategoriesData;
  late MockProductsData mockProductsData;
  late MockOrdersData mockOrdersData;

  setUp(() {
    mockDashboardData = MockDashboardData();
    mockCategoriesData = MockCategoriesData();
    mockProductsData = MockProductsData();
    mockOrdersData = MockOrdersData();

    // تجهيز الـ Streams الوهمية لأن الـ Bloc يشترك فيها فور تشغيله في الـ initState
    // نضع Stream فارغاً لكي لا ينهار الـ Bloc أثناء التحضير
    when(
      mockCategoriesData.onCategoryAdded,
    ).thenAnswer((_) => const Stream.empty());
    when(
      mockProductsData.onProductAdded,
    ).thenAnswer((_) => const Stream.empty());
    when(mockOrdersData.onOrderAdded).thenAnswer((_) => const Stream.empty());
    when(
      mockCategoriesData.onCategoryDeleted,
    ).thenAnswer((_) => const Stream.empty());
    when(
      mockProductsData.onProductDeleted,
    ).thenAnswer((_) => const Stream.empty());
    when(mockOrdersData.onOrderDeleted).thenAnswer((_) => const Stream.empty());
  });

  group('DashboardBloc - اختبار جلب بيانات لوحة التحكم', () {
    // كائن وهمي يمثل البيانات الناجحة العائدة من السيرفر
    final tDashboardModel =
        DashboardModel(); // افترضنا أن الكلاس يستقبل متغيرات فارغة للتبسيط

    // 1. اختبار حالة النجاح (Success)
    blocTest<DashboardBloc, DashboardState>(
      'يجب أن يطلق [loading, success] عند جلب بيانات الداشبورد بنجاح من السيرفر',
      build: () {
        // Arrange: عندما يطلب الـ Bloc البيانات، أرجع Right وبداخلها الموديل الناجح
        when(
          mockDashboardData.getDashboardData(),
        ).thenAnswer((_) async => Right(tDashboardModel));

        // بناء الـ Bloc وتمرير النسخ الوهمية له
        return DashboardBloc(
          dashboardData: mockDashboardData,
          categoriesData: mockCategoriesData,
          productsData: mockProductsData,
          ordersData: mockOrdersData,
        );
      },
      act: (bloc) => bloc.add(
        const DashboardEvent.getData(),
      ), // Act: أرسلنا حدث جلب البيانات
      expect: () => [
        const DashboardState.loading(), // ننتظر أولاً حالة التحميل
        DashboardState.success(
          tDashboardModel,
        ), // ننتظر ثانياً حالة النجاح ومجئ البيانات
      ],
    );

    // 2. اختبار حالة الفشل (Failure)
    blocTest<DashboardBloc, DashboardState>(
      'يجب أن يطلق [loading, failure] عندما يفشل السيرفر في إعادة البيانات',
      build: () {
        // Arrange: عندما يطلب الـ Bloc البيانات، أرجع Left وبداخلها كائن الفشل
        when(
          mockDashboardData.getDashboardData(),
        ).thenAnswer((_) async => Left(ServerFailure('خطأ في الاتصال')));

        return DashboardBloc(
          dashboardData: mockDashboardData,
          categoriesData: mockCategoriesData,
          productsData: mockProductsData,
          ordersData: mockOrdersData,
        );
      },
      act: (bloc) => bloc.add(const DashboardEvent.getData()),
      expect: () => [
        const DashboardState.loading(),
        const DashboardState.failure(
          'خطأ في الاتصال',
        ), // نتحقق من خروج حالة الفشل ومعها الرسالة الصحيحة
      ],
    );
  });
}
