import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/features/auth/register/bloc/register_bloc.dart';

@GenerateMocks([AuthData])
import 'register_bloc_test.mocks.dart';

void main() {
  // تهيئة القيم الافتراضية للـ Either لمنع مشاكل الـ Mocking مع fpdart
  provideDummy<Either<Failure, Map<String, dynamic>>>(const Right({}));

  late MockAuthData mockAuthData;

  setUp(() {
    mockAuthData = MockAuthData();
  });

  final tName = 'بدر عبد الله';
  final tEmail = 'badr@example.com';
  final tPassword = 'password123';
  final tFailureMessage = 'البريد الإلكتروني مسجل مسبقاً';

  // اختبار 1: نجاح التسجيل وجلب بيانات المستخدم بنجاح (Happy Path)
  blocTest<RegisterBloc, RegisterState>(
    'يجب أن يطلق [loading, success] عند نجاح الـ register وجلب بيانات الـ me بنجاح',
    build: () {
      when(
        mockAuthData.register(name: tName, email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Right({'token': 'fake_token'}));

      when(mockAuthData.me()).thenAnswer(
        (_) async => const Right({
          'data': {'role': 'store_keeper'},
        }),
      );

      return RegisterBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(
      RegisterEvent.submitted(name: tName, email: tEmail, password: tPassword),
    ),
    expect: () => [
      const RegisterState.loading(),
      const RegisterState.success(),
    ],
  );

  // اختبار 2: فشل عملية الـ register نفسها من السيرفر (مثل إيميل مكرر)
  blocTest<RegisterBloc, RegisterState>(
    'يجب أن يطلق [loading, failure] عندما تفشل عملية الـ register من السيرفر',
    build: () {
      when(
        mockAuthData.register(name: tName, email: tEmail, password: tPassword),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));

      return RegisterBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(
      RegisterEvent.submitted(name: tName, email: tEmail, password: tPassword),
    ),
    expect: () => [
      const RegisterState.loading(),
      RegisterState.failure(tFailureMessage),
    ],
  );

  // اختبار 3: نجاح الـ register ولكن فشل دالة جلب بيانات المستخدم me()
  blocTest<RegisterBloc, RegisterState>(
    'يجب أن يطلق [loading, failure] عندما تنجح الـ register وتفشل دالة الـ me',
    build: () {
      when(
        mockAuthData.register(name: tName, email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Right({'token': 'fake_token'}));

      when(mockAuthData.me()).thenAnswer(
        (_) async => Left(ServerFailure('فشل جلب بيانات الحساب المكتملة')),
      );

      return RegisterBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(
      RegisterEvent.submitted(name: tName, email: tEmail, password: tPassword),
    ),
    expect: () => [
      const RegisterState.loading(),
      const RegisterState.failure('فشل جلب بيانات الحساب المكتملة'),
    ],
  );
}
