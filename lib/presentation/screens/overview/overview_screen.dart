import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/overview_provider.dart';
import '../../widgets/project_filter_bar.dart';
import '../../widgets/metric_card.dart';
import '../../widgets/key_metrics_card.dart';
import '../../widgets/time_period_selector.dart';
import '../../../core/theme/app_colors.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<OverviewProvider>(context, listen: false);
      provider.loadProjects().then((_) {
        provider.loadMetrics();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            final provider = Provider.of<OverviewProvider>(context, listen: false);
            await provider.refresh();
          },
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                title: const Text('Overview'),
                pinned: true,
                floating: false,
                backgroundColor: AppColors.backgroundPrimary,
              ),
              
              // Content
              SliverToBoxAdapter(
                child: Consumer<OverviewProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoading && provider.projects.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(48.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (provider.errorMessage != null && provider.projects.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 64,
                              color: AppColors.error,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              provider.errorMessage!,
                              style: const TextStyle(color: AppColors.textSecondary),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                provider.loadProjects();
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Project Filter
                          ProjectFilterBar(
                            projects: provider.projects,
                            selectedProjectId: provider.selectedProjectId,
                            onProjectSelected: (projectId) {
                              provider.selectProject(projectId);
                            },
                          ),
                          const SizedBox(height: 24),
                          
                          // Metric Cards Grid (2x2)
                          if (provider.metrics != null) ...[
                            _buildMetricGrid(provider),
                            const SizedBox(height: 24),
                            
                            // Key Metrics Section
                            _buildKeyMetricsSection(context, provider),
                          ] else if (provider.isLoading) ...[
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(48.0),
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          ] else if (provider.errorMessage != null) ...[
                            Center(
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.error_outline,
                                    size: 48,
                                    color: AppColors.error,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    provider.errorMessage!,
                                    style: const TextStyle(color: AppColors.textSecondary),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {
                                      provider.loadMetrics(forceRefresh: true);
                                    },
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricGrid(OverviewProvider provider) {
    final metrics = provider.metrics!;
    
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.1,
      children: [
        MetricCard(
          icon: Icons.access_time,
          iconColor: AppColors.orange,
          title: 'Active Trials',
          value: provider.formatNumber(metrics.activeTrials),
        ),
        MetricCard(
          icon: Icons.calendar_today,
          iconColor: AppColors.orange,
          title: 'Active Subscriptions',
          value: provider.formatNumber(metrics.activeSubscriptions),
        ),
        MetricCard(
          icon: Icons.attach_money,
          iconColor: AppColors.green,
          title: 'MRR',
          value: provider.formatCurrency(metrics.mrr),
        ),
        MetricCard(
          icon: Icons.people,
          iconColor: AppColors.blue,
          title: 'Active Users',
          value: provider.formatNumber(metrics.activeUsers),
        ),
      ],
    );
  }

  Widget _buildKeyMetricsSection(BuildContext context, OverviewProvider provider) {
    final metrics = provider.metrics!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Key Metrics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.info_outline,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const Spacer(),
            TimePeriodSelector(
              selectedPeriod: TimePeriod.last28Days, // TODO: Make this stateful
              onPeriodChanged: (period) {
                // TODO: Implement period change
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        KeyMetricsCard(
          icon: Icons.attach_money,
          iconColor: AppColors.green,
          title: 'Revenue',
          value: provider.formatCurrency(metrics.revenue),
          changePercent: metrics.revenueChangePercent,
        ),
        const SizedBox(height: 12),
        KeyMetricsCard(
          icon: Icons.access_time,
          iconColor: AppColors.orange,
          title: 'New Trials',
          value: provider.formatNumber(metrics.newTrials),
          changePercent: metrics.newTrialsChangePercent,
        ),
        const SizedBox(height: 12),
        KeyMetricsCard(
          icon: Icons.download,
          iconColor: AppColors.blue,
          title: 'Installations',
          value: provider.formatNumber(metrics.installations),
          changePercent: metrics.installationsChangePercent,
        ),
      ],
    );
  }
}

