import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/orders/data/orders_data.dart';
import 'package:purchase_request_manager/features/orders/feature/add/bloc/add_order_bloc.dart'; // قم بتعديل المسار حسب مشروعك
import 'package:purchase_request_manager/model/product_model.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/core/class/failure.dart';

@GenerateMocks([OrdersData])
import 'add_order_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية لمنع تعارض الـ Mocking مع كلاسات fpdart العائدة
  provideDummy<Either<Failure, List<ProductModel>>>(const Right([]));
  provideDummy<Either<Failure, List<CategoryModel>>>(const Right([]));
  provideDummy<Either<Failure, void>>(const Right(null));

  late MockOrdersData mockOrdersData;

  setUp(() {
    mockOrdersData = MockOrdersData();
  });

  // بيانات تجريبية للاختبارات
  final tProducts = [
    ProductModel(id: 10, name: 'شاشة حاسوب', price: 600, categoryId: 1),
    ProductModel(id: 20, name: 'كابل شبكة', price: 50, categoryId: 2),
    ProductModel(id: 30, name: 'منتج عشوائي', price: 100, categoryId: 0),
  ];

  final tCategories = [
    CategoryModel(id: 1, name: 'شاشات'),
    CategoryModel(id: 2, name: 'شبكات'),
  ];

  final tFailureMessage = 'خطأ اتصال بقاعدة البيانات';

  // ==================== 1. اختبارات جلب البيانات المبدئية (Load Data) ====================

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يطلق حالات التحميل وحقن المنتجات ثم حقن الأصناف وإضافة صنف بدون تصنيف بنجاح',
    build: () {
      when(
        mockOrdersData.getProducts(),
      ).thenAnswer((_) async => Right(tProducts));
      when(
        mockOrdersData.getCategories(),
      ).thenAnswer((_) async => Right(tCategories));
      return AddOrderBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const AddOrderEvent.loadData()),
    expect: () => [
      // 1. بداية استدعاء الدالة: تفعيل حالة الـ loading
      isA<AddOrderState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة الـ status هي loading',
        true,
      ),
      // 2. نجاح جلب المنتجات: حقن قائمة المنتجات وتصفير المعرف ولكن الـ categories لا تزال فارغة
      isA<AddOrderState>()
          .having((state) => state.products.length, 'حقن المنتجات المجلوبة', 3)
          .withSelectedCategoryId(0),
      // 3. نجاح جلب الأصناف: حقن قائمة الأصناف وإضافة خيار "بدون تصنيف" (-1) واستقرار الـ status على initial
      isA<AddOrderState>()
          .having(
            (state) => state.status.maybeWhen(
              initial: () => true,
              orElse: () => false,
            ),
            'استقرار حالة الـ status على initial',
            true,
          )
          .having(
            (state) => state.categories.length,
            'حقن الأصناف مع إضافة الصنف الافتراضي',
            3,
          )
          .having(
            (state) => state.categories.last.id,
            'معرف القسم الافتراضي المضاف محلياً',
            -1,
          ),
    ],
  );

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يطلق [loading, noData] عندما تعود قائمة المنتجات فارغة من السيرفر ويتوقف التنفيذ',
    build: () {
      when(
        mockOrdersData.getProducts(),
      ).thenAnswer((_) async => const Right([]));
      return AddOrderBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const AddOrderEvent.loadData()),
    expect: () => [
      isA<AddOrderState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة التحميل',
        true,
      ),
      isA<AddOrderState>().having(
        (state) =>
            state.status.maybeWhen(noData: () => true, orElse: () => false),
        'حالة ال· status تحولت إلى noData لعدم وجود منتجات',
        true,
      ),
    ],
  );

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يطلق [loading, serverFailure] عندما تفشل عملية جلب المنتجات من البداية',
    build: () {
      when(
        mockOrdersData.getProducts(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return AddOrderBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(const AddOrderEvent.loadData()),
    expect: () => [
      isA<AddOrderState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'حالة التحميل',
        true,
      ),
      isA<AddOrderState>().having(
        (state) => state.status.maybeWhen(
          serverFailure: (msg) => msg == tFailureMessage,
          orElse: () => false,
        ),
        'إطلاق خطأ خادم Laravel بنجاح',
        true,
      ),
    ],
  );

  // ==================== 2. اختبار تصفية وفلترة المنتجات (Select Category) ====================

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يقوم بفلترة المنتجات التابعة للقسم المختار وتحديث كائن الـ filteredProducts بالملي',
    seed: () => AddOrderState(products: tProducts, categories: tCategories),
    build: () => AddOrderBloc(mockOrdersData),
    act: (bloc) => bloc.add(
      AddOrderEvent.selectCategory(CategoryModel(id: 1, name: 'شاشات')),
    ),
    expect: () => [
      isA<AddOrderState>()
          .withSelectedCategoryId(1)
          .having(
            (state) => state.filteredProducts.length,
            'عدد المنتجات المفلترة للقسم رقم 1',
            1,
          )
          .having(
            (state) => state.filteredProducts.first.name,
            'اسم المنتج المفلتر المتاح',
            'شاشة حاسوب',
          ),
    ],
  );

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يقوم بفلترة المنتجات التي لا تملك قسماً (categoryId == 0) عند اختيار قسم بدون تصنيف (-1)',
    seed: () => AddOrderState(products: tProducts, categories: tCategories),
    build: () => AddOrderBloc(mockOrdersData),
    act: (bloc) => bloc.add(
      AddOrderEvent.selectCategory(CategoryModel(id: -1, name: 'بدون تصنيف')),
    ),
    expect: () => [
      isA<AddOrderState>()
          .withSelectedCategoryId(-1)
          .having(
            (state) => state.filteredProducts.length,
            'عدد المنتجات غير المصنفة المفلترة',
            1,
          )
          .having(
            (state) => state.filteredProducts.first.id,
            'معرف المنتج غير المصنف المكتشف',
            30,
          ),
    ],
  );

  // ==================== 3. اختبارات إدارة السلة محلياً (Add / Update / Remove Product) ====================

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يضيف المنتج إلى السلة لأول مرة بجمالية تقديرية ويقوم بزيادة الكمية وتحديث الإجمالي للريال عند تكراره',
    seed: () => const AddOrderState(),
    build: () => AddOrderBloc(mockOrdersData),
    act: (bloc) => bloc
      ..add(
        AddOrderEvent.addOrUpdateProduct(
          ProductModel(id: 10, name: 'شاشة حاسوب', price: 600),
        ),
      )
      ..add(
        AddOrderEvent.addOrUpdateProduct(
          ProductModel(id: 10, name: 'شاشة حاسوب', price: 600),
        ),
      ),
    expect: () => [
      // بعد الإضافة الأولى: كمية 1، السعر الإجمالي 600 ريال
      isA<AddOrderState>()
          .having(
            (state) => state.selectedItems.length,
            'إضافة أول عنصر للسلة',
            1,
          )
          .having(
            (state) => state.selectedItems.first['quantity'],
            'كمية العنصر الأول',
            1,
          )
          .having(
            (state) => state.totalEstimatedPrice,
            'السعر التقديري بعد الإضافة الأولى بالريال',
            600.0,
          ),
      // بعد الإضافة الثانية لنفس العنصر: تظل المصفوفة بطول 1 وتزيد الكمية إلى 2، السعر الإجمالي 1200 ريال
      isA<AddOrderState>()
          .having(
            (state) => state.selectedItems.length,
            'تأكيد عدم تكرار كائنات السلة',
            1,
          )
          .having(
            (state) => state.selectedItems.first['quantity'],
            'زيادة الكمية تراكمياً',
            2,
          )
          .having(
            (state) => state.totalEstimatedPrice,
            'السعر التقديري المحدث بالريال',
            1200.0,
          ),
    ],
  );

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن ينقص كمية المنتج داخل السلة بمقدار 1 ويقوم بحذفه تماماً من المصفوفة إذا وصلت كميته لصفر',
    seed: () => const AddOrderState(
      selectedItems: [
        {
          'product_id': 10,
          'productName': 'شاشة حاسوب',
          'price': 600,
          'quantity': 2,
        },
      ],
      totalEstimatedPrice: 1200,
    ),
    build: () => AddOrderBloc(mockOrdersData),
    act: (bloc) => bloc
      ..add(const AddOrderEvent.removeProduct(10))
      ..add(const AddOrderEvent.removeProduct(10)),
    expect: () => [
      // بعد النقص الأول: تراجع الكمية لـ 1، وتحديث السعر لـ 600 ريال
      isA<AddOrderState>()
          .having(
            (state) => state.selectedItems.first['quantity'],
            'تراجع كمية المنتج المختار',
            1,
          )
          .having(
            (state) => state.totalEstimatedPrice,
            'تحديث السعر التقديري نزولاً بالريال',
            600.0,
          ),
      // بعد النقص الثاني: مسح العنصر تماماً وتصفير السعر
      isA<AddOrderState>()
          .having(
            (state) => state.selectedItems.length,
            'حذف العنصر تماماً من السلة لانتهاء الكمية',
            0,
          )
          .having(
            (state) => state.totalEstimatedPrice,
            'تصفير السعر التقديري النهائي للطلب بالريال',
            0.0,
          ),
    ],
  );

  // ==================== 4. اختبارات إرسال الطلب النهائي (Send Order) ====================

  blocTest<AddOrderBloc, AddOrderState>(
    'يجب أن يطلق [loading, success] ويقوم بتصفير السلة بالكامل محلياً عند نجاح إرسال الطلب وحقنه بالسيرفر',
    seed: () => const AddOrderState(
      selectedItems: [
        {
          'product_id': 20,
          'productName': 'كابل شبكة',
          'price': 50,
          'quantity': 2,
        },
      ],
      totalEstimatedPrice: 100,
    ),
    build: () {
      // التحقق من تصفية وفلترة الهيكل المبعوث للـ Map الخارجي ومطابقة المدخلات
      when(
        mockOrdersData.sendOrder({
          'items': [
            {'product_id': 20, 'quantity': 2},
          ],
          'notes': 'طلب مستعجل لقسم المشتريات',
        }),
      ).thenAnswer((_) async => const Right(null));
      return AddOrderBloc(mockOrdersData);
    },
    act: (bloc) => bloc.add(
      const AddOrderEvent.sendOrder(notes: 'طلب مستعجل لقسم المشتريات'),
    ),
    expect: () => [
      // 1. الانتقال لحالة الـ loading أثناء تنفيذ الـ HTTP Request
      isA<AddOrderState>().having(
        (state) =>
            state.status.maybeWhen(loading: () => true, orElse: () => false),
        'بدء إرسال البيانات',
        true,
      ),
      // 2. نجاح الإرسال: الـ status هي success، وتصفير السلة وقيمة الـ totalEstimatedPrice تماماً لتهيئة الشاشة
      isA<AddOrderState>()
          .having(
            (state) => state.status.maybeWhen(
              success: () => true,
              orElse: () => false,
            ),
            'الحالة النهائية هي success بنجاح',
            true,
          )
          .having(
            (state) => state.selectedItems.length,
            'تفريغ وتنظيف السلة بالكامل بعد النجاح',
            0,
          )
          .having(
            (state) => state.totalEstimatedPrice,
            'تصفير السعر التقديري للعملية الجديدة بالريال',
            0.0,
          ),
    ],
  );
}

// دالة تمديد (Extension) مخصصة لتنظيف كود الفحص ومنع تكراره وجعل القراءة غاية في الجمال والاحترافية
extension on TypeMatcher<AddOrderState> {
  TypeMatcher<AddOrderState> withSelectedCategoryId(int id) {
    return having(
      (state) => state.selectedCategoryId,
      'المعرف المختار selectedCategoryId',
      id,
    );
  }
}
