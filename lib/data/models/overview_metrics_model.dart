import 'package:equatable/equatable.dart';

class OverviewMetricsModel extends Equatable {
  final int activeTrials;
  final int activeSubscriptions;
  final double mrr; // Monthly Recurring Revenue
  final int activeUsers;
  final double revenue;
  final double revenueChangePercent;
  final int newTrials;
  final double newTrialsChangePercent;
  final int installations;
  final double installationsChangePercent;

  const OverviewMetricsModel({
    required this.activeTrials,
    required this.activeSubscriptions,
    required this.mrr,
    required this.activeUsers,
    required this.revenue,
    required this.revenueChangePercent,
    required this.newTrials,
    required this.newTrialsChangePercent,
    required this.installations,
    required this.installationsChangePercent,
  });

  factory OverviewMetricsModel.fromJson(Map<String, dynamic> json) {
    // A estrutura real da API pode variar, ajustar conforme necessário
    final metrics = json['metrics'] as List<dynamic>? ?? [];
    
    // Valores padrão
    int activeTrials = 0;
    int activeSubscriptions = 0;
    double mrr = 0.0;
    int activeUsers = 0;
    double revenue = 0.0;
    double revenueChangePercent = 0.0;
    int newTrials = 0;
    double newTrialsChangePercent = 0.0;
    int installations = 0;
    double installationsChangePercent = 0.0;

    // Processar métricas da resposta
    for (var metric in metrics) {
      if (metric is Map<String, dynamic>) {
        final metricType = metric['type'] as String? ?? '';
        final value = metric['value'];
        final changePercent = metric['change_percent'] as double? ?? 0.0;

        switch (metricType) {
          case 'active_trials':
            activeTrials = value is int ? value : 0;
            break;
          case 'active_subscriptions':
            activeSubscriptions = value is int ? value : 0;
            break;
          case 'mrr':
            mrr = value is num ? value.toDouble() : 0.0;
            break;
          case 'active_users':
            activeUsers = value is int ? value : 0;
            break;
          case 'revenue':
            revenue = value is num ? value.toDouble() : 0.0;
            revenueChangePercent = changePercent;
            break;
          case 'new_trials':
            newTrials = value is int ? value : 0;
            newTrialsChangePercent = changePercent;
            break;
          case 'installations':
            installations = value is int ? value : 0;
            installationsChangePercent = changePercent;
            break;
        }
      }
    }

    return OverviewMetricsModel(
      activeTrials: activeTrials,
      activeSubscriptions: activeSubscriptions,
      mrr: mrr,
      activeUsers: activeUsers,
      revenue: revenue,
      revenueChangePercent: revenueChangePercent,
      newTrials: newTrials,
      newTrialsChangePercent: newTrialsChangePercent,
      installations: installations,
      installationsChangePercent: installationsChangePercent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'active_trials': activeTrials,
      'active_subscriptions': activeSubscriptions,
      'mrr': mrr,
      'active_users': activeUsers,
      'revenue': revenue,
      'revenue_change_percent': revenueChangePercent,
      'new_trials': newTrials,
      'new_trials_change_percent': newTrialsChangePercent,
      'installations': installations,
      'installations_change_percent': installationsChangePercent,
    };
  }

  @override
  List<Object> get props => [
        activeTrials,
        activeSubscriptions,
        mrr,
        activeUsers,
        revenue,
        revenueChangePercent,
        newTrials,
        newTrialsChangePercent,
        installations,
        installationsChangePercent,
      ];
}

