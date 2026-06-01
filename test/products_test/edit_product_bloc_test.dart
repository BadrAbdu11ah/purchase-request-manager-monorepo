import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/products/feature/edit/bloc/edit_product_bloc.dart'; // قم بتعديل المسار حسب مشروعك
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([CategoriesData, ProductsData])
import 'edit_product_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لمنع أخطاء التوليد والمحاكاة لـ fpdart
  provideDummy<Either<Failure, List<CategoryModel>>>(const Right([]));
  provideDummy<Either<Failure, ProductModel>>(Right(ProductModel()));

  late MockCategoriesData mockCategoriesData;
  late MockProductsData mockProductsData;

  setUp(() {
    mockCategoriesData = MockCategoriesData();
    mockProductsData = MockProductsData();
  });

  final tCategoriesList = [CategoryModel(id: 1, name: 'أجهزة إلكترونية')];
  final tSelectedCategory = CategoryModel(id: 3, name: 'أجهزة شبكات');
  final tFailureMessage = 'خطأ في خادم Laravel، يرجى المحاولة لاحقاً';
  final tProductId = 42;

  // ==================== 1. اختبارات جلب الأصناف للتعديل (Load Categories) ====================

  blocTest<EditProductBloc, EditProductState>(
    'يجب أن يطلق [loading, initial] ويقوم بتحديث الأصناف المتاحة بنجاح عند جلبها من السيرفر',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Right(tCategoriesList));
      return EditProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(const EditProductEvent.loadCategories()),
    expect: () => [
      // 1. فحص حالة الـ loading
      isA<EditProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      // 2. فحص حالة الـ initial والبيانات العائدة
      isA<EditProductState>()
          .having(
            (state) => state.status.maybeWhen(
              initial: () => true,
              orElse: () => false,
            ),
            'حالة الـ status هي initial',
            true,
          )
          .having((state) => state.categories.length, 'طول قائمة الأصناف', 1)
          .having(
            (state) => state.categories.first.name,
            'اسم أول صنف',
            'أجهزة إلكترونية',
          ),
    ],
  );

  blocTest<EditProductBloc, EditProductState>(
    'يجب أن يطلق [loading, failureServer] عندما يفشل جلب الأصناف ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return EditProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(const EditProductEvent.loadCategories()),
    expect: () => [
      isA<EditProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<EditProductState>().having(
        (state) => state.status.maybeWhen(
          failureServer: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'حالة الـ status هي failureServer بالرسالة المحددة',
        true,
      ),
    ],
  );

  // ==================== 2. اختبار اختيار الصنف (Select Category) ====================

  blocTest<EditProductBloc, EditProductState>(
    'يجب أن يقوم بتحديث كائن الـ selectedCategory المختار بالتعديل داخل الـ state',
    build: () => EditProductBloc(
      productsData: mockProductsData,
      categoriesData: mockCategoriesData,
    ),
    act: (bloc) =>
        bloc.add(EditProductEvent.selectCategory(category: tSelectedCategory)),
    expect: () => [
      isA<EditProductState>().having(
        (state) => state.selectedCategory.id,
        'معرّف الصنف المختار المحدث',
        3,
      ),
    ],
  );

  // ==================== 3. اختبارات إرسال وحفظ التعديلات (Submit Product) ====================

  blocTest<EditProductBloc, EditProductState>(
    'يجب أن يطلق [loading, success] عند تعديل وحفظ بيانات المنتج بنجاح من السيرفر',
    seed: () => EditProductState(selectedCategory: tSelectedCategory),
    build: () {
      // محاكاة سلوك الـ Bloc الحالي الذي يستدعي addProduct داخلياً
      when(
        mockProductsData.editProducts(42, 'طابعة معدلة', 850, 3, 'حبة', '5'),
      ).thenAnswer((_) async => Right(ProductModel()));
      return EditProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(
      EditProductEvent.submit(
        id: tProductId,
        name: 'طابعة معدلة',
        price: 850,
        unit: 'حبة',
        minLimit: '5',
      ),
    ),
    expect: () => [
      isA<EditProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<EditProductState>().having(
        (state) =>
            state.status.maybeWhen(success: () => true, orElse: () => false),
        'حالة الـ status هي success',
        true,
      ),
    ],
  );

  blocTest<EditProductBloc, EditProductState>(
    'يجب أن يطلق [loading, failure] عندما ترفض عملية الحفظ والتعديل ويعود السيرفر بـ ServerFailure',
    seed: () => EditProductState(selectedCategory: tSelectedCategory),
    build: () {
      when(
        mockProductsData.editProducts(42, 'طابعة معدلة', 850, 3, 'حبة', '5'),
      ).thenAnswer((_) async => Left(ServerFailure('بيانات الحقول غير صالحة')));
      return EditProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(
      EditProductEvent.submit(
        id: tProductId,
        name: 'طابعة معدلة',
        price: 850,
        unit: 'حبة',
        minLimit: '5',
      ),
    ),
    expect: () => [
      isA<EditProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<EditProductState>().having(
        (state) => state.status.maybeWhen(
          failure: (message) => message == 'بيانات الحقول غير صالحة',
          orElse: () => false,
        ),
        'حالة الـ status هي failure برسالة الخطأ',
        true,
      ),
    ],
  );
}
