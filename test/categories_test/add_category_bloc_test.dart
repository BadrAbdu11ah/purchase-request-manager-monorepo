import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/categories/feature/add/bloc/add_category_bloc.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([CategoriesData])
import 'add_category_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لتناسب الدالة addCategories التي تعيد CategoryModel عند النجاح
  provideDummy<Either<Failure, CategoryModel>>(
    Right(CategoryModel(id: 0, name: '')),
  );

  late MockCategoriesData mockCategoriesData;

  setUp(() {
    mockCategoriesData = MockCategoriesData();
  });

  final tCategoryName = 'أثاث مكتبي';
  final tFailureMessage = 'اسم الصنف مسجل مسبقاً في النظام';

  // اختبار 1: نجاح إضافة صنف جديد (Happy Path)
  blocTest<AddCategoryBloc, AddCategoryState>(
    'يجب أن يطلق [loading, success] عند إضافة صنف جديد بنجاح وتلقي رد إيجابي من السيرفر',
    build: () {
      when(mockCategoriesData.addCategories(tCategoryName)).thenAnswer(
        (_) async => Right(CategoryModel(id: 10, name: tCategoryName)),
      );
      return AddCategoryBloc(mockCategoriesData);
    },
    act: (bloc) => bloc.add(AddCategoryEvent.submit(name: tCategoryName)),
    expect: () => [
      // نتحقق من الـ status باستخدام maybeWhen الخاص بـ Freezed لتفادي فخ الـ References في الذاكرة
      isA<AddCategoryState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة جاري التحميل loading',
        true,
      ),
      isA<AddCategoryState>().having(
        (state) => state.maybeWhen(success: () => true, orElse: () => false),
        'الحالة تم النجاح success',
        true,
      ),
    ],
  );

  // اختبار 2: فشل إضافة الصنف من السيرفر (مثل اسم مكرر)
  blocTest<AddCategoryBloc, AddCategoryState>(
    'يجب أن يطلق [loading, failure] عندما ترفض عملية الإضافة ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockCategoriesData.addCategories(tCategoryName),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return AddCategoryBloc(mockCategoriesData);
    },
    act: (bloc) => bloc.add(AddCategoryEvent.submit(name: tCategoryName)),
    expect: () => [
      isA<AddCategoryState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة جاري التحميل loading',
        true,
      ),
      isA<AddCategoryState>().having(
        (state) => state.maybeWhen(
          failure: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'الحالة فشل مع رسالة الخطأ الصحيحة',
        true,
      ),
    ],
  );
}
