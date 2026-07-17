import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/formatters/app_formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  NoticeCategory _filter = NoticeCategory.all;

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(noticesProvider.notifier);
    final notices = controller.filter(_filter);
    return AppScaffold(
      title: 'Avisos',
      actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list))
      ],
      child: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              clipBehavior: Clip.none,
              children: [
                for (final item in NoticeCategory.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: _filter == item,
                      label: Text(_label(item)),
                      showCheckmark: false,
                      avatar: _filter == item
                          ? const Icon(
                              Icons.circle,
                              size: 8,
                              color: AppColors.goldDark,
                            )
                          : null,
                      onSelected: (_) => setState(() => _filter = item),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              itemCount: notices.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final notice = notices[index];
                return AppNoticeCard(
                    notice: notice,
                    onTap: () => context.push('/notices/${notice.id}'));
              },
            ),
          ),
        ],
      ),
    );
  }

  String _label(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.all => 'Todos',
      NoticeCategory.general => 'Geral',
      NoticeCategory.ministries => 'Ministérios',
      NoticeCategory.leaders => 'Líderes',
      NoticeCategory.important => 'Importantes',
      NoticeCategory.event => 'Eventos',
    };
  }
}

class NoticeDetailScreen extends ConsumerWidget {
  const NoticeDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notice =
        ref.watch(noticesProvider).firstWhere((item) => item.id == id);
    return AppScaffold(
      title: 'Aviso',
      showBack: true,
      child: ListView(
        children: [
          Text(notice.title, style: AppTextStyles.displayLarge),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            AppBadge(label: formatDate(notice.date)),
            AppBadge(label: notice.audience),
          ]),
          const SizedBox(height: AppSpacing.xxl),
          AppCard(child: Text(notice.fullText, style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 18),
          AppPrimaryButton(
              label: 'Confirmar leitura',
              icon: Icons.check,
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Leitura confirmada.')))),
          if (notice.canJoin) ...[
            const SizedBox(height: 12),
            AppSecondaryButton(
                label: 'Vou participar',
                icon: Icons.event_available,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Participação registrada.')))),
          ],
        ],
      ),
    );
  }
}
