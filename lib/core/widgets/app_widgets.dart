import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/formatters/app_formatters.dart';
import '../../shared/models/app_models.dart';
import '../../shared/models/enums.dart';
import 'app_button.dart';
import 'app_card.dart';

class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({super.key, required this.title, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppTextStyles.headingMedium)),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, this.color = AppColors.gold});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(label, style: AppTextStyles.label.copyWith(color: color)),
    );
  }
}

class AppStatusChip extends StatelessWidget {
  const AppStatusChip({super.key, required this.status});

  final Object status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      OfferingStatus.confirmed || PrayerStatus.answered || ScheduleStatus.confirmed || OrderStatus.ready => AppColors.success,
      OfferingStatus.pending || PrayerStatus.received || PrayerStatus.praying || ScheduleStatus.pending || OrderStatus.received || OrderStatus.preparing => AppColors.pending,
      _ => AppColors.error,
    };
    return AppBadge(label: statusLabel(status), color: color);
  }
}

class AppAvatar extends StatelessWidget {
  const AppAvatar({super.key, required this.name, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.surfaceLight,
      child: Text(
        name.split(' ').take(2).map((part) => part[0]).join(),
        style: AppTextStyles.label.copyWith(color: AppColors.white),
      ),
    );
  }
}

class AppMetricCard extends StatelessWidget {
  const AppMetricCard({super.key, required this.metric});

  final DashboardMetric metric;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(metric.label, style: AppTextStyles.label),
          const SizedBox(height: 8),
          Text(metric.value, style: AppTextStyles.metric),
          const SizedBox(height: 8),
          Text(metric.change, style: AppTextStyles.label.copyWith(color: AppColors.success)),
        ],
      ),
    );
  }
}

class AppEventCard extends StatelessWidget {
  const AppEventCard({super.key, required this.event, required this.onTap, required this.onConfirm});

  final ChurchEvent event;
  final VoidCallback onTap;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DateBadge(date: event.date),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: AppTextStyles.headingMedium),
                const SizedBox(height: 6),
                Text('${event.time} • ${event.place}', style: AppTextStyles.bodyMedium),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    AppBadge(label: event.confirmed ? 'Confirmado' : 'Aberto'),
                    AppSecondaryButton(
                      label: event.confirmed ? 'Participando' : 'Quero participar',
                      icon: Icons.check,
                      onPressed: event.confirmed ? null : onConfirm,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppNoticeCard extends StatelessWidget {
  const AppNoticeCard({super.key, required this.notice, required this.onTap});

  final Notice notice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      highlight: !notice.isRead,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(notice.title, style: AppTextStyles.headingMedium)),
              if (!notice.isRead) const AppBadge(label: 'Novo'),
            ],
          ),
          const SizedBox(height: 8),
          Text(notice.description, style: AppTextStyles.bodyMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              AppBadge(label: notice.audience),
              AppBadge(label: formatDate(notice.date), color: AppColors.textMuted),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  const _DateBadge({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    const months = ['JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN', 'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ'];
    return Container(
      width: 58,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.goldDark),
      ),
      child: Column(
        children: [
          Text('${date.day}', style: AppTextStyles.metric),
          Text(months[date.month - 1], style: AppTextStyles.label.copyWith(color: AppColors.goldLight)),
        ],
      ),
    );
  }
}
