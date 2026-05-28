part of 'dashboard_bloc.dart';

@freezed
class DashboardState with _$DashboardState {
  // // الحالة الابتدائية قبل بدء أي عملية
  const factory DashboardState.initial() = _Initial;

  // // حالة التحميل (Shimmer أو CircularProgress)
  const factory DashboardState.loading() = _Loading;

  // // حالة النجاح وتأتي محملة بالبيانات فقط دون متغيرات زائدة
  const factory DashboardState.success(DashboardModel dashboardModel) =
      _Success;

  // // حالة الخطأ وتأتي محملة برسالة أو كائن الخطأ
  const factory DashboardState.failure(String errorMessage) = _Failure;
}
