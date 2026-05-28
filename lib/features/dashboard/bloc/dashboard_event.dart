part of 'dashboard_bloc.dart';

@freezed
class DashboardEvent with _$DashboardEvent {
  // // حدث جلب البيانات الرئيسي عند فتح الصفحة
  const factory DashboardEvent.getData() = GetDashboardDataEvent;

  // // حدث تحديث البيانات (Swipe to Refresh أو التحديث التلقائي)
  const factory DashboardEvent.refresh() = RefreshDashboardEvent;
}
