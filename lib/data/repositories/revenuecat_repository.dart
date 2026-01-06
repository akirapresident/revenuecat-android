import '../datasources/remote/revenuecat_api_client.dart';
import '../models/project_model.dart';
import '../models/overview_metrics_model.dart';
import '../models/api_response.dart';

class RevenueCatRepository {
  final RevenueCatApiClient apiClient;

  RevenueCatRepository({required this.apiClient});

  Future<ApiResponse<ProjectModel>> getProjects() async {
    return await apiClient.getProjects();
  }

  Future<OverviewMetricsModel> getOverviewMetrics(
    String projectId, {
    String? currency,
  }) async {
    return await apiClient.getOverviewMetrics(projectId, currency: currency);
  }
}

