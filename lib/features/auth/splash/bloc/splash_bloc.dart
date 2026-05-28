import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchase_request_manager/features/auth/data/auth_data.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final AuthData authData;

  SplashBloc(this.authData) : super(const SplashState.initial()) {
    on<SplashEvent>((event, emit) async {
      await event.when(
        checkSession: () async {
          // 1. الانتظار لمدة ثانيتين لعرض الشعار (Splash Screen)
          await Future.delayed(const Duration(seconds: 2));

          // 2. قراءة التوكن من التخزين الآمن
          final token = await authData.storage.read(key: 'token');

          if (token == null || token.isEmpty) {
            emit(const SplashState.unauthenticated());
            return;
          }

          // 3.  تحميل الـ Role المخزن محلياً فوراً لضمان سرعة استجابة الواجهات
          await authData.loadSavedRole();

          // 4. محاولة تحديث بيانات الجلسة من السيرفر للتأكد من صلاحية التوكن
          final meResult = await authData.me();

          await meResult.fold(
            (failure) async {
              await authData.deleteAuthData();
              emit(const SplashState.unauthenticated());
            },
            (data) async {
              emit(const SplashState.authenticated());
            },
          );
        },
      );
    });
  }
}
