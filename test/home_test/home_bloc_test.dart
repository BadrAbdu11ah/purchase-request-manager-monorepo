import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:purchase_request_manager/features/auth/data/auth_data.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/features/home/bloc/home_bloc.dart';

@GenerateMocks([AuthData])
import 'home_bloc_test.mocks.dart';

void main() {
  provideDummy<Either<Failure, Unit>>(const Right(unit));

  late MockAuthData mockAuthData;

  setUp(() {
    mockAuthData = MockAuthData();
  });

  final tFailureMessage = 'فشل الاتصال بالسيرفر أثناء تسجيل الخروج';

  // ==================== اختبارات تغيير الصفحات ====================
  blocTest<HomeBloc, HomeState>(
    'يجب أن يقوم بتحديث قيمة currentPage عند إطلاق حدث تغيير الصفحة ChangePage',
    build: () => HomeBloc(mockAuthData),
    act: (bloc) => bloc.add(const HomeEvent.changePage(index: 2)),
    expect: () => [
      isA<HomeState>().having((state) => state.currentPage, 'currentPage', 2),
    ],
  );

  // ==================== اختبارات تسجيل الخروج (Logout) ====================

  // اختبار 1: نجاح تسجيل الخروج (Happy Path)
  blocTest<HomeBloc, HomeState>(
    'يجب أن يطلق [loading, success] عند نجاح عملية الـ logout من السيرفر',
    build: () {
      when(mockAuthData.logout()).thenAnswer((_) async => const Right(unit));
      return HomeBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(const HomeEvent.logout()),
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        const HomeStatus.loading(),
      ),
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        const HomeStatus.success(),
      ),
    ],
  );

  // اختبار 2: فشل تسجيل الخروج
  blocTest<HomeBloc, HomeState>(
    'يجب أن يطلق [loading, failure] عندما تفشل عملية الـ logout ويعود السيرفر بـ ServerFailure',
    build: () {
      when(
        mockAuthData.logout(),
      ).thenAnswer((_) async => Left(ServerFailure(tFailureMessage)));
      return HomeBloc(mockAuthData);
    },
    act: (bloc) => bloc.add(const HomeEvent.logout()),
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        const HomeStatus.loading(),
      ),
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.failure(tFailureMessage),
      ),
    ],
  );
}
