import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/products/feature/add/bloc/add_product_bloc.dart'; // قم بتعديل المسار حسب مشروعك
import 'package:purchase_request_manager/features/categories/data/categories_data.dart';
import 'package:purchase_request_manager/features/products/data/products_data.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([CategoriesData, ProductsData])
import 'add_product_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لمنع مشاكل الـ Mocking مع كلاسات fpdart
  provideDummy<Either<Failure, List<CategoryModel>>>(const Right([]));
  provideDummy<Either<Failure, ProductModel>>(Right(ProductModel()));

  late MockCategoriesData mockCategoriesData;
  late MockProductsData mockProductsData;

  setUp(() {
    mockCategoriesData = MockCategoriesData();
    mockProductsData = MockProductsData();
  });

  final tCategoriesList = [CategoryModel(id: 1, name: 'أجهزة إلكترونية')];
  final tSelectedCategory = CategoryModel(id: 5, name: 'أدوات مكتبية');
  final tFailureMessage = 'فشل الاتصال بالسيرفر، جاري المحاولة';

  // ==================== 1. اختبارات جلب الأصناف (Load Categories) ====================

  blocTest<AddProductBloc, AddProductState>(
    'يجب أن يطلق [loading, initial] ويحدث مصفوفة الأصناف عند جلبها بنجاح من السيرفر',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Right(tCategoriesList));
      return AddProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(const AddProductEvent.loadCategories()),
    expect: () => [
      // 1. التحقق من حالة الـ loading
      isA<AddProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      // 2. التحقق من حالة الـ initial وتحديث مصفوفة الأصناف بنجاح
      isA<AddProductState>()
          .having(
            (state) => state.status.maybeWhen(
              initial: () => true,
              orElse: () => false,
            ),
            'حالة الـ status هي initial',
            true,
          )
          .having((state) => state.categories.length, 'طول مصفوفة الأصناف', 1)
          .having((state) => state.categories.first.id, 'معرف أول صنف', 1),
    ],
  );

  blocTest<AddProductBloc, AddProductState>(
    'يجب أن يطلق [loading, failureServer] عندما تفشل عملية جلب الأصناف ويعود بـ ServerFailure',
    build: () {
      when(
        mockCategoriesData.getCategories(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return AddProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(const AddProductEvent.loadCategories()),
    expect: () => [
      isA<AddProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<AddProductState>().having(
        (state) => state.status.maybeWhen(
          failureServer: (message) => message == tFailureMessage,
          orElse: () => false,
        ),
        'حالة الـ status هي failureServer وتحمل الرسالة الصحيحة',
        true,
      ),
    ],
  );

  // ==================== 2. اختبار اختيار الصنف (Select Category) ====================

  blocTest<AddProductBloc, AddProductState>(
    'يجب أن يقوم بتحديث قيمة الـ selectedCategory فقط بدون تغيير الـ status عند اختيار صنف',
    build: () => AddProductBloc(
      productsData: mockProductsData,
      categoriesData: mockCategoriesData,
    ),
    act: (bloc) =>
        bloc.add(AddProductEvent.selectCategory(category: tSelectedCategory)),
    expect: () => [
      isA<AddProductState>().having(
        (state) => state.selectedCategory.id,
        'معرف الصنف المختار selectedCategory.id',
        5,
      ),
    ],
  );

  // ==================== 3. اختبارات حفظ وحقن المنتج (Submit Product) ====================

  blocTest<AddProductBloc, AddProductState>(
    'يجب أن يطلق [loading, success] عند حفظ المنتج بنجاح وتمرير رقم القسم المختار من الـ state',
    seed: () => AddProductState(selectedCategory: tSelectedCategory),
    build: () {
      when(
        mockProductsData.addProduct('شاشة', 1500, 5, 'حبة', '10'),
      ).thenAnswer((_) async => Right(ProductModel()));
      return AddProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(
      const AddProductEvent.submit(
        name: 'شاشة',
        price: 1500,
        unit: 'حبة',
        minLimit: '10',
      ),
    ),
    expect: () => [
      isA<AddProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<AddProductState>().having(
        (state) =>
            state.status.maybeWhen(success: () => true, orElse: () => false),
        'حالة الـ status هي success',
        true,
      ),
    ],
  );

  blocTest<AddProductBloc, AddProductState>(
    'يجب أن يطلق [loading, failure] عندما يفشل السيرفر في إضافة المنتج ويعود بـ ServerFailure',
    seed: () => AddProductState(selectedCategory: tSelectedCategory),
    build: () {
      when(
        mockProductsData.addProduct('شاشة', 1500, 5, 'حبة', '10'),
      ).thenAnswer((_) async => Left(ServerFailure('اسم المنتج مكرر')));
      return AddProductBloc(
        productsData: mockProductsData,
        categoriesData: mockCategoriesData,
      );
    },
    act: (bloc) => bloc.add(
      const AddProductEvent.submit(
        name: 'شاشة',
        price: 1500,
        unit: 'حبة',
        minLimit: '10',
      ),
    ),
    expect: () => [
      isA<AddProductState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      isA<AddProductState>().having(
        (state) => state.status.maybeWhen(
          failure: (message) => message == 'اسم المنتج مكرر',
          orElse: () => false,
        ),
        'حالة الـ status هي failure وتحمل رسالة خطأ الإضافة',
        true,
      ),
    ],
  );
}
