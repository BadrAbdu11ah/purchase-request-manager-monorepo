import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/model/user_model.dart';
import 'package:purchase_request_manager/services/api_service.dart';

class AuthData {
  final ApiService apiService;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  AuthData(this.apiService);

  UserModel? currentUser;

  String get role => currentUser?.role ?? '';
  bool get canManageInventory => role == 'store_keeper';

  Future<void> saveAuthData(Map<String, dynamic> data) async {
    final token = data['token']?.toString();
    if (token != null && token.isNotEmpty) {
      await storage.write(key: 'token', value: token);
    }

    final userData = data['data'];
    if (userData is Map<String, dynamic>) {
      currentUser = UserModel.fromJson(userData);
      // حفظ الـ Role محلياً لضمان قراءته عند تشغيل التطبيق فجأة
      if (currentUser?.role != null) {
        await storage.write(key: 'user_role', value: currentUser!.role!);
      }
    }
  }

  // دالة تُستدعى في شاشة الـ Splash لمعرفة الـ Role المسجل مسبقاً
  Future<void> loadSavedRole() async {
    final savedRole = await storage.read(key: 'user_role');
    if (savedRole != null) {
      currentUser = UserModel(role: savedRole);
    }
  }

  Future<void> deleteAuthData() async {
    await storage.delete(key: 'token');
    await storage.delete(key: 'user_role'); // تصفير الـ role عند الخروج
    currentUser = null;
  }

  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  }) async {
    final response = await apiService.post(ApiEndpoints.login, {
      'email': email.trim(),
      'password': password,
    }, auth: false);

    return response.fold((failure) => Left(failure), (data) async {
      await saveAuthData(data);
      return Right(data);
    });
  }

  Future<Either<Failure, Map<String, dynamic>>> register({
    required String name,
    required String email,
    required String password,
    String? role,
  }) async {
    final body = <String, dynamic>{
      'name': name.trim(),
      'email': email.trim(),
      'password': password,
    };

    if (role != null && role.isNotEmpty) {
      body['role'] = role;
    }

    final response = await apiService.post(
      ApiEndpoints.register,
      body,
      auth: false,
    );

    return response.fold((failure) => Left(failure), (data) async {
      await saveAuthData(data);
      return Right(data);
    });
  }

  Future<Either<Failure, Map<String, dynamic>>> me() async {
    final response = await apiService.get(ApiEndpoints.me);

    return response.fold((failure) => Left(failure), (data) {
      final userData = data['data'];
      if (userData is Map<String, dynamic>) {
        currentUser = UserModel.fromJson(userData);
      }
      return Right(data);
    });
  }

  Future<Either<Failure, Unit>> logout() async {
    final response = await apiService.post(ApiEndpoints.logout, {});

    await deleteAuthData();

    return response.fold(
      (failure) => Left(failure),
      (_) => const Right(
        unit,
      ), // unit تعني نجاح الإجراء بدون بيانات عائدة من fpdart
    );
  }
}
