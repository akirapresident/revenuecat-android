import 'package:flutter/foundation.dart';
import '../../data/repositories/revenuecat_repository.dart';
import '../../data/models/project_model.dart';
import '../../data/models/overview_metrics_model.dart';
import '../../core/utils/date_formatter.dart';

class OverviewProvider extends ChangeNotifier {
  final RevenueCatRepository repository;

  OverviewProvider({required this.repository});

  List<ProjectModel> _projects = [];
  OverviewMetricsModel? _metrics;
  String? _selectedProjectId;
  bool _isLoading = false;
  String? _errorMessage;
  DateTime? _lastFetchTime;
  static const Duration _cacheDuration = Duration(minutes: 1);

  List<ProjectModel> get projects => _projects;
  OverviewMetricsModel? get metrics => _metrics;
  String? get selectedProjectId => _selectedProjectId;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool get _shouldRefreshCache {
    if (_lastFetchTime == null) return true;
    return DateTime.now().difference(_lastFetchTime!) > _cacheDuration;
  }

  Future<void> loadProjects() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await repository.getProjects();
      _projects = response.items;
      
      // Se não há projeto selecionado e há projetos, selecionar o primeiro
      if (_selectedProjectId == null && _projects.isNotEmpty) {
        _selectedProjectId = _projects.first.id;
      }
    } catch (e) {
      _errorMessage = 'Failed to load projects: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMetrics({bool forceRefresh = false}) async {
    if (_selectedProjectId == null) {
      _errorMessage = 'No project selected';
      notifyListeners();
      return;
    }

    if (!forceRefresh && !_shouldRefreshCache && _metrics != null) {
      return; // Use cached data
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final metrics = await repository.getOverviewMetrics(_selectedProjectId!);
      _metrics = metrics;
      _lastFetchTime = DateTime.now();
    } catch (e) {
      _errorMessage = 'Failed to load metrics: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectProject(String? projectId) {
    _selectedProjectId = projectId;
    _metrics = null; // Clear metrics when changing project
    _lastFetchTime = null;
    loadMetrics();
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadMetrics(forceRefresh: true);
  }

  String formatCurrency(double value) {
    // Default to BRL, can be made configurable later
    return DateFormatter.formatCurrency(value, 'BRL');
  }

  String formatNumber(int value) {
    return DateFormatter.formatNumber(value);
  }
}

