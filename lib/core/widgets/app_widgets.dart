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
  const AppSectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: colors.gold,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            title,
            style: AppTextStyles.headingMedium.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (action != null)
          TextButton.icon(
            onPressed: onAction,
            iconAlignment: IconAlignment.end,
            icon: const Icon(Icons.arrow_forward_rounded, size: 16),
            label: Text(action!),
            style: TextButton.styleFrom(
              foregroundColor: colors.goldDark,
              visualDensity: VisualDensity.compact,
            ),
          ),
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
    final colors = context.palette;
    final effectiveColor = color == AppColors.gold ? colors.gold : color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: effectiveColor.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: effectiveColor.withValues(alpha: 0.24)),
      ),
      child: Text(
        label,
        style: AppTextStyles.label.copyWith(
          color: effectiveColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class AppStatusChip extends StatelessWidget {
  const AppStatusChip({super.key, required this.status});

  final Object status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      OfferingStatus.confirmed ||
      PrayerStatus.answered ||
      ScheduleStatus.confirmed ||
      OrderStatus.ready =>
        AppColors.success,
      OfferingStatus.pending ||
      PrayerStatus.received ||
      PrayerStatus.praying ||
      ScheduleStatus.pending ||
      OrderStatus.received ||
      OrderStatus.preparing =>
        AppColors.pending,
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
    final colors = context.palette;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: colors.gold.withValues(alpha: 0.16),
      child: Text(
        name.split(' ').take(2).map((part) => part[0]).join(),
        style: AppTextStyles.label.copyWith(
          color: colors.goldDark,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class AppMetricCard extends StatelessWidget {
  const AppMetricCard({super.key, required this.metric});

  final DashboardMetric metric;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return AppCard(
      padding: EdgeInsets.zero,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.surfaceElevated,
              colors.surface,
              colors.sage.withValues(alpha: 0.10),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(metric.label, style: AppTextStyles.label),
              const SizedBox(height: 8),
              Text(
                metric.value,
                style: AppTextStyles.metric.copyWith(
                  color: colors.textPrimary,
                  fontSize: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                metric.change,
                style: AppTextStyles.label.copyWith(
                  color: colors.success,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppEventCard extends StatelessWidget {
  const AppEventCard(
      {super.key,
      required this.event,
      required this.onTap,
      required this.onConfirm});

  final ChurchEvent event;
  final VoidCallback onTap;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _EventCover(event: event),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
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
                      Text(
                        '${event.time} • ${event.place}',
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          AppBadge(
                            label: event.confirmed ? 'Confirmado' : 'Aberto',
                            color: event.confirmed
                                ? AppColors.success
                                : AppColors.goldDark,
                          ),
                          AppSecondaryButton(
                            label: event.confirmed
                                ? 'Participando'
                                : 'Quero participar',
                            icon: Icons.check_rounded,
                            onPressed: event.confirmed ? null : onConfirm,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EventCover extends StatelessWidget {
  const _EventCover({required this.event});

  final ChurchEvent event;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 8,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.ink,
              AppColors.clay.withValues(alpha: 0.92),
              AppColors.gold.withValues(alpha: 0.84),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -34,
              top: -44,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cream.withValues(alpha: 0.14),
                ),
              ),
            ),
            Positioned(
              left: 18,
              bottom: 18,
              right: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBadge(
                    label: 'Agenda',
                    color: AppColors.cream,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.headingLarge.copyWith(
                      color: AppColors.cream,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  notice.isRead
                      ? Icons.mark_email_read_outlined
                      : Icons.campaign_rounded,
                  color: AppColors.goldDark,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(notice.title, style: AppTextStyles.headingMedium),
              ),
              if (!notice.isRead) const AppBadge(label: 'Novo'),
            ],
          ),
          const SizedBox(height: 12),
          Text(notice.description, style: AppTextStyles.bodyMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              AppBadge(label: notice.audience),
              AppBadge(
                  label: formatDate(notice.date), color: AppColors.textMuted),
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
    const months = [
      'JAN',
      'FEV',
      'MAR',
      'ABR',
      'MAI',
      'JUN',
      'JUL',
      'AGO',
      'SET',
      'OUT',
      'NOV',
      'DEZ'
    ];
    return Container(
      width: 60,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.16),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '${date.day}',
            style: AppTextStyles.metric.copyWith(
              color: AppColors.cream,
              fontSize: 22,
            ),
          ),
          Text(
            months[date.month - 1],
            style: AppTextStyles.label.copyWith(
              color: AppColors.goldLight,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
