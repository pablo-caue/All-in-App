import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../shared/mock/mock_data.dart';
import '../../../shared/providers/app_providers.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      title: 'Notificações',
      child: ListView(
        children: [
          AppPrimaryButton(
            label: 'Marcar todas como lidas',
            icon: Icons.done_all,
            onPressed: () {
              ref.read(currentUserProvider.notifier).clearNotifications();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notificações marcadas como lidas.')));
            },
          ),
          const SizedBox(height: 16),
          for (final item in MockData.notifications)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                onTap: () => context.go(item.route),
                child: Row(
                  children: [
                    Icon(Icons.notifications_none, color: item.read ? AppColors.textMuted : AppColors.gold),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: AppTextStyles.headingMedium),
                          Text('${item.description} • ${item.time}', style: AppTextStyles.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
