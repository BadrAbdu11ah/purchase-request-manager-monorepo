import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/features/orders/feature/view/bloc/view_orders_bloc.dart'; // قم بتعديل المسار حسب مشروعك
import 'package:purchase_request_manager/model/order/order_model.dart';
import 'package:purchase_request_manager/model/order/paginated_orders.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([OrdersData])
import 'view_orders_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لتجنب أخطاء محاكاة الـ fpdart وميكيتو
  provideDummy<Either<Failure, PaginatedOrders>>(
    Right(PaginatedOrders(orders: [], currentPage: 1, lastPage: 1, total: 0)),
  );
  provideDummy<Either<Failure, void>>(const Right(null));

  late MockOrdersData mockOrdersData;
  late StreamController<void> orderAddedController;

  setUp(() {
    mockOrdersData = MockOrdersData();
    orderAddedController = StreamController<void>.broadcast();

    // ربط المجرى المزيف ليتمكن البلوك من بدء الاستماع فور الإنشاء داخل الـ Constructor
    when(
      mockOrdersData.onOrderAdded,
    ).thenAnswer((_) => orderAddedController.stream);
  });

  tearDown(() {
    orderAddedController.close();
  });

  // إعداد البيانات التجريبية للاختبارات
  final tOrdersPage1 = [
    OrderModel(
      id: 101,
      totalEstimatedPrice: 1500,
    ), // سيستخدم نظامك العملة المعتمدة محلياً (الريال السعودي)
    OrderModel(id: 102, totalEstimatedPrice: 3400),
  ];

  final tOrdersPage2 = [OrderModel(id: 103, totalEstimatedPrice: 450)];

  final tFailureMessage = 'حدث خطأ غير متوقع في خادم Laravel';

  // ==================== 1. اختبارات الصفحة الأولى (Page 1) ====================

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يطلق [loading, success بالصفحة 1, success بالصفحة 2] عند نجاح جلب الصفحة الأولى ولم تنته الصفحات بعد',
    build: () {
      when(mockOrdersData.getOrders(1)).thenAnswer(
        (_) async => Right(
          PaginatedOrders(
            orders: tOrdersPage1,
            currentPage: 1,
            lastPage: 3,
            total: 5,
          ),
        ),
      );
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const ViewOrdersEvent.loadOrders()),
    expect: () => [
      // 1. حالة الـ loading المبدئية
      isA<ViewOrdersState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),

      // 2. الـ Emit الأول للنجاح: حفظ البيانات والـ currentPage لا يزال 1
      isA<ViewOrdersState>()
          .having(
            (state) => state.status.maybeWhen(
              success: () => true,
              orElse: () => false,
            ),
            'حالة الـ status هي success الأولى',
            true,
          )
          .having((state) => state.orders.length, 'عدد عناصر الصفحة الأولى', 2)
          .having(
            (state) => state.currentPage,
            'العداد لا يزال في الصفحة الأولى قبل التحديث',
            1,
          ),

      // 3. الـ Emit الثاني للنجاح: تحديث العداد وزيادته للانتقال إلى الصفحة 2
      isA<ViewOrdersState>()
          .having(
            (state) => state.status.maybeWhen(
              success: () => true,
              orElse: () => false,
            ),
            'حالة الـ status هي success المستقرة',
            true,
          )
          .having(
            (state) => state.currentPage,
            'الانتقال الفعلي إلى الصفحة التالية',
            2,
          )
          .having((state) => state.isLastPage, 'هل وصلنا للنهاية؟', false),
    ],
  );

  // ==================== 2. اختبارات الترقيم التراكمي (Pagination - Page 2) ====================

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يطلق [تحميل سفلي, دمج العناصر, قفل الصفحة الأخيرة] بالتوالي عند جلب الصفحة الثانية والأخيرة بنجاح',
    seed: () => ViewOrdersState(
      status: const ViewOrdersStatus.success(),
      orders: tOrdersPage1,
      currentPage: 2,
    ),
    build: () {
      when(mockOrdersData.getOrders(2)).thenAnswer(
        (_) async => Right(
          PaginatedOrders(
            orders: tOrdersPage2,
            currentPage: 2,
            lastPage: 2,
            total: 3,
          ),
        ),
      );
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const ViewOrdersEvent.loadOrders()),
    expect: () => [
      // 1. الـ Emit الأول: تفعيل مؤشر التحميل السفلي للـ Pagination
      isA<ViewOrdersState>().having(
        (state) => state.isPaginationLoading,
        'تفعيل مؤشر التحميل السفلي للـ Pagination',
        true,
      ),

      // 2. الـ Emit الثاني (داخل الـ fold للنجاح): إيقاف المؤشر ودمج القائمة، والـ isLastPage لا يزال false
      isA<ViewOrdersState>()
          .having(
            (state) => state.isPaginationLoading,
            'إيقاف مؤشر التحميل السفلي بعد دمج البيانات',
            false,
          )
          .having(
            (state) => state.orders.length,
            'مجموع القائمة المدمجة تراكمياً',
            3,
          )
          .having(
            (state) => state.orders.last.id,
            'آخر عنصر مدمج من الصفحة الثانية',
            103,
          )
          .having(
            (state) => state.isLastPage,
            'حالة الصفحة الأخيرة قبل الفحص الخارجي',
            false,
          ),

      // 3. الـ Emit الثالث (خارج الـ fold): تحديث حالة الصفحة الأخيرة لوقف الطلبات المستقبلية
      isA<ViewOrdersState>()
          .having(
            (state) => state.isPaginationLoading,
            'ثبات إيقاف مؤشر التحميل السفلي',
            false,
          )
          .having(
            (state) => state.orders.length,
            'ثبات عناصر القائمة المدمجة',
            3,
          )
          .having(
            (state) => state.isLastPage,
            'تفعيل حالة الصفحة الأخيرة (isLastPage: true)',
            true,
          ),
    ],
  );

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يطلق رسالة فشل السيرفر ويعيد مؤشر الـ isPaginationLoading إلى false عند سقوط عملية جلب الصفحة التالية للطلبات',
    seed: () => ViewOrdersState(
      status: const ViewOrdersStatus.success(),
      orders: tOrdersPage1,
      currentPage: 2,
    ),
    build: () {
      when(
        mockOrdersData.getOrders(2),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const ViewOrdersEvent.loadOrders()),
    expect: () => [
      isA<ViewOrdersState>().having(
        (state) => state.isPaginationLoading,
        'بدء تحميل تراكمي مؤقت',
        true,
      ),
      isA<ViewOrdersState>()
          .having(
            (state) => state.isPaginationLoading,
            'إيقاف تحميل الـ Pagination',
            false,
          )
          .having(
            (state) => state.status.maybeWhen(
              failure: (msg) => msg == tFailureMessage,
              orElse: () => false,
            ),
            'وصول رسالة الخطأ',
            true,
          ),
    ],
  );

  // ==================== 3. اختبار التحديث التلقائي (Refresh Event) ====================

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يصفر العداد، ثم يطلق تحميل، ثم نجاح، ثم زيادة العداد بالترتيب عند إرسال إشارة في مجرى onOrderAdded',
    seed: () => ViewOrdersState(
      status: const ViewOrdersStatus.success(),
      orders: tOrdersPage2,
      currentPage: 3,
      isLastPage: true,
    ),
    build: () {
      when(mockOrdersData.getOrders(1)).thenAnswer(
        (_) async => Right(
          PaginatedOrders(
            orders: tOrdersPage1,
            currentPage: 1,
            lastPage: 2,
            total: 2,
          ),
        ),
      );
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) {
      // محاكاة إرسال جرس إضافة طلب جديد من السيرفر
      orderAddedController.add(null);
    },
    expect: () => [
      // 1. الـ Emit الأول (بداية الـ refresh): تصفير مؤشرات الصفحات والـ status لا يزال success القديم
      isA<ViewOrdersState>()
          .having((state) => state.currentPage, 'تصفير الصفحة الحالية إلى 1', 1)
          .having(
            (state) => state.isLastPage,
            'إلغاء قفل الصفحة الأخيرة لفتح الباب للبيانات الجديدة',
            false,
          ),

      // 2. الـ Emit الثاني (بداية الـ _onLoadOrders): تحويل الـ status إلى loading لبدء التحميل من جديد
      isA<ViewOrdersState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'تحويل الحالة الحالية إلى loading',
        true,
      ),

      // 3. الـ Emit الثالث (داخل الـ fold للنجاح): عودة البيانات المحدثة، والعداد لا يزال 1
      isA<ViewOrdersState>()
          .having(
            (state) => state.status.maybeWhen(
              success: () => true,
              orElse: () => false,
            ),
            'نجاح جلب الصفحة الأولى المحدثة',
            true,
          )
          .having(
            (state) => state.orders.length,
            'حجم البيانات الجديدة المجلوبة',
            2,
          )
          .having(
            (state) => state.currentPage,
            'العداد لا يزال 1 قبل التحديث الزمني',
            1,
          ),

      // 4. الـ Emit الرابع (خارج الـ fold): تحديث عداد الصفحات وزيادته تمهيداً للـ Pagination المستقبلية
      isA<ViewOrdersState>()
          .having(
            (state) => state.status.maybeWhen(
              success: () => true,
              orElse: () => false,
            ),
            'استقرار حالة النجاح النهائية',
            true,
          )
          .having(
            (state) => state.currentPage,
            'تحديث العداد الفعلي لـ 2 استعداداً للتراكم',
            2,
          )
          .having(
            (state) => state.isLastPage,
            'التأكد من عدم قفل الصفحة الأخيرة',
            false,
          ),
    ],
  );

  // ==================== 4. اختبارات الحذف التفاؤلي (Optimistic Deletion) ====================

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يقوم بحذف الطلب محلياً فوراً لمنع الـ Lag مع تصفير رسالة الحذف ثم يطلق كبسولة التأكيد عند قبول الحذف من Laravel',
    seed: () => ViewOrdersState(
      status: const ViewOrdersStatus.success(),
      orders: tOrdersPage1,
    ),
    build: () {
      when(
        mockOrdersData.removeOrder(101),
      ).thenAnswer((_) async => const Right(null));
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const ViewOrdersEvent.delete(id: 101)),
    expect: () => [
      // 1. التحديث التفاؤلي الفوري: يتبقى عنصر واحد والرسالة فارغة تماماً لتمهيد الـ Snack-bar أو الـ Toast
      isA<ViewOrdersState>()
          .having(
            (state) => state.orders.length,
            'الحذف المحلي الفوري السريع',
            1,
          )
          .having(
            (state) => state.deleteMessage,
            'تصفير رسالة التنبيه القديمة',
            '',
          ),
      // 2. الاستجابة المستقرة والناجحة النهائية من السيرفر بتأكيد الحذف
      isA<ViewOrdersState>()
          .having(
            (state) => state.orders.length,
            'تأكيد ثبات القائمة المحذوفة محلياً',
            1,
          )
          .having(
            (state) => state.orders.first.id,
            'العنصر المتبقي الوحيد هو 102',
            102,
          )
          .having(
            (state) => state.deleteMessage,
            'ظهور رسالة تأكيد النجاح النهائية للمستخدم',
            'تم حذف المنتج',
          ),
    ],
  );

  blocTest<ViewOrdersBloc, ViewOrdersState>(
    'يجب أن يتراجع عن الحذف التفاؤلي (Rollback) ويعيد القائمة القديمة كاملة إذا رفض السيرفر الحذف',
    seed: () => ViewOrdersState(
      status: const ViewOrdersStatus.success(),
      orders: tOrdersPage1,
    ),
    build: () {
      when(mockOrdersData.removeOrder(101)).thenAnswer(
        (_) async => Left(ServerFailure('لا يمكن حذف الطلب؛ معتمد مسبقاً')),
      );
      return ViewOrdersBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const ViewOrdersEvent.delete(id: 101)),
    expect: () => [
      // 1. الحذف المحلي المؤقت
      isA<ViewOrdersState>().having(
        (state) => state.orders.length,
        'الحذف التفاؤلي السريع محلياً',
        1,
      ),
      // 2. تفعيل التراجع (Rollback) وإعادة العنصرين كاملين لعدم تضليل المستخدم برغم فشل نص رسالة التطبيق الافتراضية
      isA<ViewOrdersState>()
          .having(
            (state) => state.orders.length,
            'إعادة العناصر كاملة بعد تفعيل الـ Rollback لحماية البيانات',
            2,
          )
          .having(
            (state) => state.deleteMessage,
            'ظهور رسالة الفشل الموحدة في البلوك',
            'فشل حذف المنتج',
          ),
    ],
  );
}
