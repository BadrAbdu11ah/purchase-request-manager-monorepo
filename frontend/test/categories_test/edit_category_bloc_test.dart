import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/categories/feature/edit/bloc/edit_category_bloc.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([CategoriesData])
import 'edit_category_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لتناسب الدالة editCategories التي تعيد CategoryModel عند النجاح
  provideDummy<Either<Failure, CategoryModel>>(
    Right(CategoryModel(id: 0, name: '')),
  );

  late MockCategoriesData mockCategoriesData;

  setUp(() {
    mockCategoriesData = MockCategoriesData();
  });

  final tCategoryId = 5;
  final tCategoryName = 'أجهزة شبكات معدلة';
  final tFailureMessage = 'فشل تحديث الصنف، الصنف غير موجود';

  // اختبار 1: نجاح تعديل الصنف (Happy Path)
  blocTest<EditCategoryBloc, EditCategoryState>(
    'يجب أن يطلق [loading, success] عند تعديل الصنف بنجاح وتلقي رد إيجابي من السيرفر',
    build: () {
      when(
        mockCategoriesData.editCategories(tCategoryId, tCategoryName),
      ).thenAnswer(
        (_) async => Right(CategoryModel(id: tCategoryId, name: tCategoryName)),
      );
      return EditCategoryBloc(mockCategoriesData);
    },
    act: (bloc) => bloc.add(
      EditCategoryEvent.submit(id: tCategoryId, name: tCategoryName),
    ),
    expect: () => [
      isA<EditCategoryState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة جاري التحميل loading',
        true,
      ),
      isA<EditCategoryState>().having(
        (state) => state.maybeWhen(success: () => true, orElse: () => false),
        'الحالة تم النجاح success',
        true,
      ),
    ],
  );

  // اختبار 2: فشل تعديل الصنف من السيرفر (Server Error)
  blocTest<EditCategoryBloc, EditCategoryState>(
    'يجب أن يطلق [loading, failure] عندما ترفض عملية التعديل ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockCategoriesData.editCategories(tCategoryId, tCategoryName),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return EditCategoryBloc(mockCategoriesData);
    },
    act: (bloc) => bloc.add(
      EditCategoryEvent.submit(id: tCategoryId, name: tCategoryName),
    ),
    expect: () => [
      isA<EditCategoryState>().having(
        (state) => state.maybeWhen(loading: () => true, orElse: () => false),
        'الحالة جاري التحميل loading',
        true,
      ),
      isA<EditCategoryState>().having(
        (state) => state.maybeWhen(
          failure: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'الحالة فشل مع رسالة الخطأ الممررة من السيرفر',
        true,
      ),
    ],
  );
}
