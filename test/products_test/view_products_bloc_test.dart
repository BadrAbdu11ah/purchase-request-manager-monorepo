import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/features/products/feature/view/bloc/view_products_bloc.dart';
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([ProductsData, AuthData])
import 'view_products_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لتفادي مشاكل الموكينج
  provideDummy<Either<Failure, List<ProductModel>>>(const Right([]));
  provideDummy<Either<Failure, Map<String, dynamic>>>(const Right({}));

  late MockProductsData mockProductsData;
  late MockAuthData mockAuthData;
  late StreamController<void> productAddedController;

  setUp(() {
    mockProductsData = MockProductsData();
    mockAuthData = MockAuthData();
    productAddedController = StreamController<void>.broadcast();

    // ربط المجرى المزيف بالدالة الأصيلة ليتمكن البلوك من الاستماع إليه داخل الـ Constructor بدون مشاكل
    when(
      mockProductsData.onProductAdded,
    ).thenAnswer((_) => productAddedController.stream);
  });

  tearDown(() {
    productAddedController.close();
  });

  // إعداد بيانات تجريبية للمنتجات باستخدام حقول افتراضية أو ممررة حسب الموديل لديك
  final tProductsList = [
    ProductModel(id: 1, name: 'طابعة ليزرية'),
    ProductModel(id: 2, name: 'لوحة مفاتيح لاسلكية'),
  ];
  final tFailureMessage = 'فشل جلب المنتجات من خادم Laravel';

  // ==================== 1. اختبارات جلب وتحديث المنتجات ====================

  blocTest<ViewProductsBloc, ViewProductsState>(
    'يجب أن يطلق [loading, success] عند طلب جلب المنتجات بنجاح من السيرفر',
    build: () {
      when(
        mockProductsData.getProducts(),
      ).thenAnswer((_) async => Right(tProductsList));
      return ViewProductsBloc(
        productsData: mockProductsData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewProductsEvent.loadProducts()),
    expect: () => [
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'حالة التحميل loading',
        true,
      ),
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, _) =>
              products.length == 2 && products.first.name == 'طابعة ليزرية',
          orElse: () => false,
        ),
        'حالة النجاح وجلب عنصرين',
        true,
      ),
    ],
  );

  blocTest<ViewProductsBloc, ViewProductsState>(
    'يجب أن يطلق [loading, failure] عندما تفشل عملية جلب المنتجات ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockProductsData.getProducts(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return ViewProductsBloc(
        productsData: mockProductsData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewProductsEvent.loadProducts()),
    expect: () => [
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'حالة التحميل loading',
        true,
      ),
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          failure: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'حالة الفشل مع رسالة الخطأ الصحيحة',
        true,
      ),
    ],
  );

  // ==================== 2. اختبار الـ Stream Subscription (صافرة الإضافة) ====================

  blocTest<ViewProductsBloc, ViewProductsState>(
    'يجب أن يطلق حدث التحديث تلقائياً ويجلب المنتجات مجدداً عند إرسال إشارة في مجرى onProductAdded',
    build: () {
      when(
        mockProductsData.getProducts(),
      ).thenAnswer((_) async => Right(tProductsList));
      return ViewProductsBloc(
        productsData: mockProductsData,
        authData: mockAuthData,
      );
    },
    act: (bloc) {
      // محاكاة إطلاق تنبيه فارغ من مجرى إضافة المنتجات
      productAddedController.add(null);
    },
    expect: () => [
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'التحديث التلقائي - تحميل',
        true,
      ),
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, _) => products.length == 2,
          orElse: () => false,
        ),
        'التحديث التلقائي - نجاح جلب البيانات',
        true,
      ),
    ],
  );

  // ==================== 3. اختبارات الحذف التفاؤلي لمنتج (Optimistic Deletion) ====================

  blocTest<ViewProductsBloc, ViewProductsState>(
    'يجب أن يحذف المنتج محلياً فوراً (تحديث تفاؤلي) ثم يطلق رسالة نجاح نهائية عند قبول الحذف من السيرفر',
    seed: () => ViewProductsState.success(products: tProductsList),
    build: () {
      when(
        mockProductsData.removeProduct(1),
      ).thenAnswer((_) async => const Right({}));
      return ViewProductsBloc(
        productsData: mockProductsData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewProductsEvent.delete(id: 1)),
    expect: () => [
      // 1. التحديث التفاؤلي المبدئي: حذف العنصر 1 محلياً وبقاء عنصر واحد والرسالة فارغة
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, deleteMessage) =>
              products.length == 1 && deleteMessage == '',
          orElse: () => false,
        ),
        'الحذف المحلي السريع الفوري',
        true,
      ),
      // 2. الاستجابة النهائية المستقرة من السيرفر
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, deleteMessage) =>
              products.first.id == 2 && deleteMessage == 'تم حذف المنتج بنجاح',
          orElse: () => false,
        ),
        'تأكيد الحذف بنجاح من السيرفر',
        true,
      ),
    ],
  );

  blocTest<ViewProductsBloc, ViewProductsState>(
    'يجب أن يتراجع عن الحذف التفاؤلي ويعيد كامل المنتجات مع رسالة خطأ واضحة إذا رفض السيرفر الحذف',
    seed: () => ViewProductsState.success(products: tProductsList),
    build: () {
      when(mockProductsData.removeProduct(1)).thenAnswer(
        (_) async =>
            Left(ServerFailure('عذراً، المنتج مرتبط بطلبات شراء حالية')),
      );
      return ViewProductsBloc(
        productsData: mockProductsData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewProductsEvent.delete(id: 1)),
    expect: () => [
      // 1. الحذف المحلي السريع المؤقت
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, deleteMessage) => products.length == 1,
          orElse: () => false,
        ),
        'الحذف التفاؤلي المؤقت لعنصر واحد',
        true,
      ),
      // 2. تفعيل الـ Rollback بعد استقبال خطأ السيرفر لإرجاع العنصرين
      isA<ViewProductsState>().having(
        (state) => state.maybeWhen(
          success: (products, deleteMessage) =>
              products.length == 2 &&
              deleteMessage ==
                  'فشل حذف المنتج: عذراً، المنتج مرتبط بطلبات شراء حالية',
          orElse: () => false,
        ),
        'التراجع وإعادة القائمة كاملة مع رسالة فشل الارتباط',
        true,
      ),
    ],
  );
}
