import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/features/auth/login/bloc/login_bloc.dart';

@GenerateMocks([AuthData])
import 'login_bloc_test.mocks.dart';

void main() {
  // 1. تهيئة القيم الافتراضية للـ Either القادمة من fpdart لمنع مشاكل الـ Mocking
  provideDummy<Either<Failure, Map<String, dynamic>>>(const Right({}));

  late MockAuthData mockAuthData;

  setUp(() {
    mockAuthData = MockAuthData();
  });

  final tEmail = 'test@example.com';
  final tPassword = 'password123';
  final tFailureMessage = 'بيانات الدخول غير صحيحة';

  // اختبار 1: نجاح الدخول وجلب بيانات المستخدم me() بنجاح
  blocTest<LoginBloc, LoginState>(
    'يجب أن يطلق [loading, success] عند نجاح الـ login وجلب بيانات الـ me بنجاح',
    build: () {
      // محاكاة نجاح دالة الـ login
      when(
        mockAuthData.login(email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Right({'token': 'fake_token'}));

      // محاكاة نجاح دالة الـ me
      when(mockAuthData.me()).thenAnswer(
        (_) async => const Right({
          'data': {'role': 'store_keeper'},
        }),
      );

      return LoginBloc(mockAuthData);
    },
    act: (bloc) =>
        bloc.add(LoginEvent.submitted(email: tEmail, password: tPassword)),
    expect: () => [const LoginState.loading(), const LoginState.success()],
  );

  // اختبار 2: فشل عملية الـ login نفسها من السيرفر
  blocTest<LoginBloc, LoginState>(
    'يجب أن يطلق [loading, failure] عندما تفشل عملية الـ login من السيرفر',
    build: () {
      when(
        mockAuthData.login(email: tEmail, password: tPassword),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));

      return LoginBloc(mockAuthData);
    },
    act: (bloc) =>
        bloc.add(LoginEvent.submitted(email: tEmail, password: tPassword)),
    expect: () => [
      const LoginState.loading(),
      LoginState.failure(tFailureMessage),
    ],
  );

  // اختبار 3: نجاح الـ login ولكن فشل دالة جلب بيانات المستخدم me()
  blocTest<LoginBloc, LoginState>(
    'يجب أن يطلق [loading, failure] عندما تنجح الـ login وتفشل دالة الـ me',
    build: () {
      // نجاح الـ login
      when(
        mockAuthData.login(email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Right({'token': 'fake_token'}));

      // فشل الـ me
      when(
        mockAuthData.me(),
      ).thenAnswer((_) async => Left(ServerFailure('فشل جلب بيانات المستخدم')));
      // Abstract classes can't be instantiated.
      // Try creating an instance of a concrete subtype.

      return LoginBloc(mockAuthData);
    },
    act: (bloc) =>
        bloc.add(LoginEvent.submitted(email: tEmail, password: tPassword)),
    expect: () => [
      const LoginState.loading(),
      const LoginState.failure('فشل جلب بيانات المستخدم'),
    ],
  );
}
