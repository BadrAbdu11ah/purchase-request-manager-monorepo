import 'package:fpdart/fpdart.dart';
import 'package:purchase_request_manager/constant/api_endpoints.dart';
import 'package:purchase_request_manager/core/class/failure.dart';
import 'package:purchase_request_manager/model/dashboard_model.dart';
import 'package:purchase_request_manager/services/api_service.dart';

class DashboardData {
  final ApiService apiService;

  DashboardData(this.apiService);

  Future<Either<Failure, DashboardModel>> getDashboardData() async {
    final result = await apiService.get(ApiEndpoints.dashboard);
    return result.fold(
      (failure) => Left(failure),
      (data) => Right(DashboardModel.fromJson(data['data'])),
    );
  }
}
