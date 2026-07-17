import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/mock/mock_data.dart';

class LeadershipScreen extends StatelessWidget {
  const LeadershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Visão Geral',
      child: ListView(
        children: [
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.22,
            children: [for (final metric in MockData.metrics) AppMetricCard(metric: metric)],
          ),
          const SizedBox(height: 20),
          AppCard(
            child: SizedBox(
              height: 230,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(leftTitles: AxisTitles(), topTitles: AxisTitles(), rightTitles: AxisTitles()),
                  barGroups: [
                    for (var i = 0; i < MockData.weeklyAttendance.length; i++)
                      BarChartGroupData(
                        x: i,
                        barRods: [BarChartRodData(toY: MockData.weeklyAttendance[i].toDouble(), color: AppColors.gold, width: 18, borderRadius: BorderRadius.circular(4))],
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          AppPrimaryButton(label: 'Dashboard financeiro', icon: Icons.insights, onPressed: () => context.push('/leadership/finance')),
          const SizedBox(height: 20),
          const _CompactList(title: 'Pedidos recentes', items: ['Maria Mendes', 'João Paulo', 'Ana Luiza', 'Pedro Henrique']),
          const _CompactList(title: 'Visitantes recentes', items: ['Lucas Ferreira', 'Juliana Souza', 'Marcos Lima', 'Carla Rocha']),
        ],
      ),
    );
  }
}

class FinanceDashboardScreen extends StatelessWidget {
  const FinanceDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      ('Ofertas do mês', r'R$ 48.650,00'),
      ('Dízimos', r'R$ 28.340,00'),
      ('Ofertas', r'R$ 15.230,00'),
      ('Missões', r'R$ 3.080,00'),
      ('Construção', r'R$ 2.000,00'),
      ('Pendentes', '9 comprovantes'),
    ];
    return AppScaffold(
      title: 'Visão Financeira',
      showBack: true,
      child: ListView(
        children: [
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.45,
            children: [
              for (final item in items)
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item.$1, style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      Text(item.$2, style: AppTextStyles.headingMedium),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          AppCard(
            child: SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(leftTitles: AxisTitles(), topTitles: AxisTitles(), rightTitles: AxisTitles()),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: AppColors.gold,
                      barWidth: 3,
                      spots: const [
                        FlSpot(0, 31),
                        FlSpot(1, 36.5),
                        FlSpot(2, 33.2),
                        FlSpot(3, 41.8),
                        FlSpot(4, 43.1),
                        FlSpot(5, 48.65),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          AppCard(child: Text('Distribuição: Dízimos 58% • Ofertas 31% • Missões 7% • Outros 4%', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 14),
          AppSecondaryButton(label: 'Ver comprovantes pendentes', icon: Icons.receipt_long, onPressed: () {}),
        ],
      ),
    );
  }
}

class _CompactList extends StatelessWidget {
  const _CompactList({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.headingMedium),
          const SizedBox(height: 10),
          AppCard(child: Text(items.join('\n'), style: AppTextStyles.bodyLarge)),
        ],
      ),
    );
  }
}
