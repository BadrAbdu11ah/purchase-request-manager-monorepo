import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/features/auth/splash/bloc/splash_bloc.dart';

// عمل الـ Mock للـ AuthData والـ FlutterSecureStorage معاً
@GenerateMocks([AuthData, FlutterSecureStorage])
import 'splash_bloc_test.mocks.dart';

void main() {
  provideDummy<Either<Failure, Map<String, dynamic>>>(const Right({}));

  late MockAuthData mockAuthData;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockAuthData = MockAuthData();
    mockStorage = MockFlutterSecureStorage();

    // ربط الـ Mock Storage بالـ Mock AuthData لأن الـ Bloc يستدعي authData.storage.read
    when(mockAuthData.storage).thenReturn(mockStorage);
  });

  // اختبار 1: عدم وجود توكن (مستخدم جديد أو قام بتسجيل الخروج مسبقاً)
  blocTest<SplashBloc, SplashState>(
    'يجب أن يطلق [unauthenticated] مباشرة إذا لم يتم العثور على توكن مخزن',
    build: () {
      when(mockStorage.read(key: 'token')).thenAnswer((_) async => null);
      return SplashBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(const SplashEvent.checkSession()),
    // الانتظار لأكثر من ثانيتين ليتخطى الـ Future.delayed الموجود في الـ Bloc
    wait: const Duration(seconds: 2),
    expect: () => [const SplashState.unauthenticated()],
  );

  // اختبار 2: التوكن موجود وصالح والسيرفر استجاب بنجاح (Happy Path)
  blocTest<SplashBloc, SplashState>(
    'يجب أن يطلق [authenticated] عندما يكون التوكن موجوداً وتنجح عملية التحقق من السيرفر me()',
    build: () {
      when(
        mockStorage.read(key: 'token'),
      ).thenAnswer((_) async => 'valid_token_123');
      when(mockAuthData.loadSavedRole()).thenAnswer((_) async => {});
      when(mockAuthData.me()).thenAnswer(
        (_) async => const Right({
          'data': {'role': 'store_keeper'},
        }),
      );

      return SplashBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(const SplashEvent.checkSession()),
    wait: const Duration(seconds: 2),
    expect: () => [const SplashState.authenticated()],
  );

  // اختبار 3: التوكن موجود محلياً ولكنه منتهي الصلاحية أو السيرفر أعاد خطأ
  blocTest<SplashBloc, SplashState>(
    'يجب أن يقوم بحذف البيانات المخزنة ويطلق [unauthenticated] إذا انتهت صلاحية التوكن أو فشل الـ me()',
    build: () {
      when(
        mockStorage.read(key: 'token'),
      ).thenAnswer((_) async => 'expired_token');
      when(mockAuthData.loadSavedRole()).thenAnswer((_) async => {});
      when(
        mockAuthData.me(),
      ).thenAnswer((_) async => Left(ServerFailure('Unauthorized')));
      when(mockAuthData.deleteAuthData()).thenAnswer((_) async => {});

      return SplashBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(const SplashEvent.checkSession()),
    wait: const Duration(seconds: 2),
    expect: () => [const SplashState.unauthenticated()],
    verify: (_) {
      // نتحقق هندسياً من أن الدالة قامت بتنظيف التخزين الفاسد لحماية التطبيق
      verify(mockAuthData.deleteAuthData()).called(1);
    },
  );
}
