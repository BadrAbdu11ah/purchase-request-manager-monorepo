part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.logout() = _Logout;
  // حدث التنقل بين التبويبات السفلية
  const factory HomeEvent.changePage({required int index}) = _ChangePage;
}
