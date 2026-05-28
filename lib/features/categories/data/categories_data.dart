import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/model/category_model.dart';
import 'package:purchase_request_manager/services/api_service.dart';

class CategoriesData {
  ApiService apiService;
  CategoriesData(this.apiService);

  // // مجرى خاص بإشارات إضافة الأصناف الجديدة
  final _categoryAddedController = StreamController<void>.broadcast();
  Stream<void> get onCategoryAdded => _categoryAddedController.stream;

  // // مجرى خاص بإشارات حذف الأصناف
  final _categoryDeletedController = StreamController<void>.broadcast();
  Stream<void> get onCategoryDeleted => _categoryDeletedController.stream;

  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    final result = await apiService.get(ApiEndpoints.categories);
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        final raw = (data['data'] ?? []) as List<dynamic>;
        final categories = raw
            .map((item) => CategoryModel.fromJson(item as Map<String, dynamic>))
            .toList();
        return Right(categories);
      },
    );
  }

  Future<Either<Failure, CategoryModel>> addCategories(String name) async {
    final result = await apiService.post(ApiEndpoints.categoryStore, {
      'name': name.trim(),
    });
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        _categoryAddedController.add(null);
        final raw = (data['data'] ?? "");
        final categories = CategoryModel.fromJson(raw as Map<String, dynamic>);
        return Right(categories);
      },
    );
  }

  Future<Either<Failure, CategoryModel>> editCategories(
    int id,
    String name,
  ) async {
    final result = await apiService.post(ApiEndpoints.categoryUpdate(id), {
      'name': name.trim(),
    });

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        _categoryAddedController.add(null);
        final raw = (data['data'] ?? "");
        final categories = CategoryModel.fromJson(raw as Map<String, dynamic>);
        return Right(categories);
      },
    );
  }

  Future<Either<Failure, Map<String, dynamic>>> removeCategory(int id) async {
    final result = await apiService.delete(ApiEndpoints.categoryDelete(id));
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (data) {
        // الأدمن يرسل إشارة (تنبيه فارغ)
        _categoryDeletedController.add(null);
        return Right(data);
      },
    );
  }
}

/*
// // إنشاء المتحكم (الأدمن) كجروب عام يتيح لأكثر من كلاس الاستماع إليه في نفس الوقت
final _categoriesRefreshController = StreamController<void>.broadcast();

// // رابط الدعوة (المجرى) الذي يسمح للبلوكات الأخرى بالدخول والاشتراك في الجروب
Stream<void> get onCategoriesChanged => _categoriesRefreshController.stream;

// // الأدمن يرسل إشارة (تنبيه فارغ) في الجروب ليعلن للجميع نجاح عملية الحذف
_categoriesRefreshController.add(null);

// // الداشبورد تشترك في الجروب وتفعل الجرس، وأول ما تسمع التنبيه تطلق حدث التحديث فوراً
_categoriesSubscription = categoriesData.onCategoriesChanged.listen((_) {
      add(const DashboardEvent.refresh());
});
*/
