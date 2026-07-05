import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/features/orders/feature/details/bloc/order_details_bloc.dart'; // قم بتعديل المسار حسب مشروعك
import 'package:purchase_request_manager/model/order/order_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([OrdersData])
import 'order_details_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لتجنب تعارض الـ Mocking مع كلاسات fpdart العائدة
  provideDummy<Either<Failure, OrderModel>>(Right(OrderModel()));

  late MockOrdersData mockOrdersData;

  setUp(() {
    mockOrdersData = MockOrdersData();
  });

  const tOrderId = 77;
  final tOrderDetails = OrderModel(id: tOrderId, totalEstimatedPrice: 2500);
  const tFailureMessage = 'فشل جلب تفاصيل طلب الشراء، السيرفر غير مستجيب';

  // ==================== اختبارات جلب تفاصيل الطلب (Load Order Details) ====================

  blocTest<OrderDetailsBloc, OrderDetailsState>(
    'يجب أن يطلق [loading, success] ويقوم بتحديث كائن الـ orderDetails بنجاح عند مطابقة المعرف بالسيرفر',
    build: () {
      when(
        mockOrdersData.getOrderDetails(tOrderId),
      ).thenAnswer((_) async => Right(tOrderDetails));
      return OrderDetailsBloc(mockOrdersData);
    },
    act: (bloc) =>
        bloc.add(const OrderDetailsEvent.loadOrderDetails(id: tOrderId)),
    expect: () => [
      // 1. التحقق من تحول الحالة إلى حالة التحميل الصريحة
      isA<OrderDetailsState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة الحالية هي loading',
        true,
      ),
      // 2. التحقق من تحول الحالة إلى نجاح وتواجد بيانات الطلب المطابقة داخلها
      isA<OrderDetailsState>()
          .having(
            (state) =>
                state.maybeWhen(success: (_) => true, orElse: () => false),
            'الحالة الحالية هي success',
            true,
          )
          .having(
            (state) => state.maybeWhen(
              success: (details) => details.id,
              orElse: () => null,
            ),
            'معرف الطلب المستلم يطابق المعرف tOrderId',
            tOrderId,
          )
          .having(
            (state) => state.maybeWhen(
              success: (details) => details.totalEstimatedPrice,
              orElse: () => null,
            ),
            'القيمة الإجمالية للطلب صحيحة ومطابقة',
            2500,
          ),
    ],
  );

  blocTest<OrderDetailsBloc, OrderDetailsState>(
    'يجب أن يطلق [loading, failure] ويحمل رسالة الخطأ الصحيحة عندما يعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockOrdersData.getOrderDetails(tOrderId),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return OrderDetailsBloc(mockOrdersData);
    },
    act: (bloc) =>
        bloc.add(const OrderDetailsEvent.loadOrderDetails(id: tOrderId)),
    expect: () => [
      // 1. الانتقال لحالة التحميل أولاً
      isA<OrderDetailsState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة الحالية هي loading',
        true,
      ),
      // 2. الانتقال لحالة الفشل وحمل رسالة السيرفر
      isA<OrderDetailsState>().having(
        (state) => state.maybeWhen(
          failure: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'الحالة الحالية هي failure وتحمل نص الخطأ الممرر من Laravel',
        true,
      ),
    ],
  );
}
