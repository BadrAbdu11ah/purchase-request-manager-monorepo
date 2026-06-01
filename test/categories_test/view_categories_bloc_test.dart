import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/categories/feature/view/bloc/view_categories_bloc.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([CategoriesData, AuthData])
import 'view_categories_bloc_test.mocks.dart';

void main() {
  provideDummy<Either<Failure, List<CategoryModel>>>(const Right([]));
  provideDummy<Either<Failure, Map<String, dynamic>>>(const Right({}));

  late MockCategoriesData mockCategoriesData;
  late MockAuthData mockAuthData;
  late StreamController<void> categoryAddedController;

  setUp(() {
    mockCategoriesData = MockCategoriesData();
    mockAuthData = MockAuthData();
    categoryAddedController = StreamController<void>.broadcast();

    // ربط المجرى المزيف بالدالة الأصيلة ليتمكن البلوك من الاستماع إليه داخل الـ Constructor
    when(
      mockCategoriesData.onCategoryAdded,
    ).thenAnswer((_) => categoryAddedController.stream);
  });

  tearDown(() {
    categoryAddedController.close();
  });

  final tCategoriesList = [
    CategoryModel(id: 1, name: 'أجهزة إلكترونية'),
    CategoryModel(id: 2, name: 'أدوات مكتبية'),
  ];
  final tFailureMessage = 'حدث خطأ في جلب البيانات من السيرفر';

  // ==================== 1. اختبارات جلب وتحديث البيانات ====================

  blocTest<ViewCategoriesBloc, ViewCategoriesState>(
    'يجب أن يطلق [loading, success] عند طلب جلب الأصناف بنجاح من السيرفر',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Right(tCategoriesList));
      return ViewCategoriesBloc(
        categoriesData: mockCategoriesData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewCategoriesEvent.loadCategories()),
    expect: () => [
      const ViewCategoriesState.loading(),
      ViewCategoriesState.success(categories: tCategoriesList),
    ],
  );

  blocTest<ViewCategoriesBloc, ViewCategoriesState>(
    'يجب أن يطلق [loading, failure] عندما تفشل عملية جلب الأصناف ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return ViewCategoriesBloc(
        categoriesData: mockCategoriesData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewCategoriesEvent.loadCategories()),
    expect: () => [
      const ViewCategoriesState.loading(),
      ViewCategoriesState.failure(tFailureMessage),
    ],
  );

  // ==================== 2. اختبار الـ Stream Subscription (صافرة الإضافة) ====================

  blocTest<ViewCategoriesBloc, ViewCategoriesState>(
    'يجب أن يطلق حدث التحديث تلقائياً ويجلب البيانات مجدداً عند إرسال إشارة في مجرى onCategoryAdded',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Right(tCategoriesList));
      return ViewCategoriesBloc(
        categoriesData: mockCategoriesData,
        authData: mockAuthData,
      );
    },
    act: (bloc) {
      // محاكاة إطلاق صافرة الإضافة من الأدمن في الباكيند
      categoryAddedController.add(null);
    },
    expect: () => [
      const ViewCategoriesState.loading(),
      ViewCategoriesState.success(categories: tCategoriesList),
    ],
  );

  // ==================== 3. اختبارات الحذف التفاؤلي (Optimistic Deletion) ====================
  blocTest<ViewCategoriesBloc, ViewCategoriesState>(
    'يجب أن يحدث الواجهة فوراً بحذف العنصر محلياً ثم يطلق نجاحاً نهائياً برسالة تأكيد عند قبول الحذف من السيرفر',
    seed: () => ViewCategoriesState.success(categories: tCategoriesList),
    build: () {
      when(
        mockCategoriesData.removeCategory(1),
      ).thenAnswer((_) async => const Right({}));
      return ViewCategoriesBloc(
        categoriesData: mockCategoriesData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewCategoriesEvent.delete(id: 1)),
    expect: () => [
      // 1. فحص التحديث التفاؤلي الفوري باستخدام maybeWhen
      isA<ViewCategoriesState>().having(
        (state) => state.maybeWhen(
          success: (categories, deleteMessage) =>
              categories.length == 1 && deleteMessage == '',
          orElse: () => false,
        ),
        'الحذف التفاؤلي الفوري محلياً',
        true,
      ),

      // 2. فحص الاستجابة النهائية من السيرفر بالنجاح
      isA<ViewCategoriesState>().having(
        (state) => state.maybeWhen(
          success: (categories, deleteMessage) =>
              categories.first.id == 2 && deleteMessage == 'تم حذف الصنف بنجاح',
          orElse: () => false,
        ),
        'تأكيد الحذف بنجاح من السيرفر ورسالة التأكيد',
        true,
      ),
    ],
  );

  blocTest<ViewCategoriesBloc, ViewCategoriesState>(
    'يجب أن يعيد القائمة القديمة مع رسالة خطأ واضحة في حال رفض السيرفر لعملية الحذف الممررة',
    seed: () => ViewCategoriesState.success(categories: tCategoriesList),
    build: () {
      when(
        mockCategoriesData.removeCategory(1),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return ViewCategoriesBloc(
        categoriesData: mockCategoriesData,
        authData: mockAuthData,
      );
    },
    act: (bloc) => bloc.add(const ViewCategoriesEvent.delete(id: 1)),
    expect: () => [
      // 1. التحديث التفاؤلي المؤقت
      isA<ViewCategoriesState>().having(
        (state) => state.maybeWhen(
          success: (categories, deleteMessage) => categories.length == 1,
          orElse: () => false,
        ),
        'الحذف المؤقت لعنصر واحد محلياً',
        true,
      ),

      // 2. التراجع وإعادة القائمة كاملة (عنصرين) مع كبسولة الخطأ
      isA<ViewCategoriesState>().having(
        (state) => state.maybeWhen(
          success: (categories, deleteMessage) =>
              categories.length == 2 &&
              deleteMessage == 'فشل حذف الصنف: $tFailureMessage',
          orElse: () => false,
        ),
        'إعادة العناصر كاملة بعد فشل السيرفر مع رسالة الخطأ',
        true,
      ),
    ],
  );
}
