import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/all_in_logo.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/mock/mock_data.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user.role == UserRole.pastor) return const _PastorHome();
    if (user.role == UserRole.musician) return const _MusicianHome();
    return const _MemberHome();
  }
}

class _MemberHome extends ConsumerWidget {
  const _MemberHome();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return AppScaffold(
      child: ListView(
        children: [
          _HomeHeader(
              userName: user.name, notifications: user.notificationCount),
          const SizedBox(height: 22),
          _HeroCard(onTap: () => context.go('/events/event-3')),
          const SizedBox(height: 24),
          const _ShortcutGrid(
            items: [
              _Shortcut('Avisos', Icons.campaign_outlined, '/notices', '5',
                  'Comunicados da igreja'),
              _Shortcut('Cantina', Icons.restaurant_outlined, '/canteen', null,
                  'Reservas para hoje'),
              _Shortcut('Escalas', Icons.event_available, '/schedules', '1',
                  'Confirme sua presença'),
              _Shortcut('Ofertas', Icons.volunteer_activism, '/offerings', null,
                  'Pix e histórico'),
              _Shortcut('Pedidos de oração', Icons.favorite_border, '/prayers',
                  null, 'Compartilhe com cuidado'),
              _Shortcut('Visitante', Icons.qr_code_2, '/visitors', null,
                  'Cadastro rápido'),
            ],
          ),
          const SizedBox(height: 24),
          const AppSectionHeader(title: 'HOJE NA ALL IN'),
          const _TodayList(),
          const SizedBox(height: 24),
          AppSectionHeader(
              title: 'PRÓXIMOS EVENTOS',
              action: 'Ver todos',
              onAction: () => context.go('/events')),
          ...MockData.events.take(3).map((event) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppEventCard(
                  event: event,
                  onTap: () => context.go('/events/${event.id}'),
                  onConfirm: () {
                    ref.read(eventsProvider.notifier).confirm(event.id);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Participação confirmada.')));
                  },
                ),
              )),
          const SizedBox(height: 12),
          const _MessageCard(),
        ],
      ),
    );
  }
}

class _MusicianHome extends ConsumerWidget {
  const _MusicianHome();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schedule = ref.watch(scheduleProvider);
    final myStatus =
        schedule.firstWhere((member) => member.name == 'Lucas Martins').status;
    return AppScaffold(
      child: ListView(
        children: [
          Text('PRÓXIMO CULTO', style: AppTextStyles.displayLarge),
          Text('Domingo, 18 de maio • 19h30', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 18),
          AppCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBadge(label: 'Teclado'),
                const SizedBox(height: 14),
                Text('Culto da Família', style: AppTextStyles.headingLarge),
                const SizedBox(height: 8),
                Text(
                    'Ensaio às 17h00 • Roupa preta • Briefing no grupo do louvor',
                    style: AppTextStyles.bodyMedium),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AppStatusChip(status: myStatus),
                    AppPrimaryButton(
                      label: 'Confirmar presença',
                      icon: Icons.check,
                      onPressed: () {
                        ref.read(scheduleProvider.notifier).updateMember(
                            'Lucas Martins', ScheduleStatus.confirmed);
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                    Text('Presença confirmada com sucesso.')));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const _ShortcutGrid(
            items: [
              _Shortcut('Repertório', Icons.library_music_outlined,
                  '/repertoire', '5', 'Tom, BPM e ordem'),
              _Shortcut('Minha escala', Icons.event_available, '/schedules',
                  null, 'Domingo às 19h30'),
              _Shortcut('Equipe', Icons.groups_outlined, '/teams', null,
                  'Louvor e técnica'),
              _Shortcut('Avisos do louvor', Icons.campaign_outlined, '/notices',
                  null, 'Briefings recentes'),
            ],
          ),
        ],
      ),
    );
  }
}

class _PastorHome extends StatelessWidget {
  const _PastorHome();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: ListView(
        children: [
          Text('VISÃO GERAL', style: AppTextStyles.displayLarge),
          Text('Resumo móvel da igreja', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.25,
            children: [
              for (final metric in MockData.metrics)
                AppMetricCard(metric: metric)
            ],
          ),
          const SizedBox(height: 22),
          const AppSectionHeader(title: 'AÇÕES RÁPIDAS'),
          const _ShortcutGrid(
            items: [
              _Shortcut('Criar aviso', Icons.add_alert_outlined, '/notices',
                  null, 'Comunique a igreja'),
              _Shortcut('Ver ofertas', Icons.volunteer_activism,
                  '/leadership/finance', null, 'Indicadores consolidados'),
              _Shortcut('Visitantes', Icons.person_add_alt, '/visitors', null,
                  'Novos contatos'),
              _Shortcut('Pedidos', Icons.favorite_border, '/prayers', null,
                  'Acompanhe oração'),
              _Shortcut('Escalas', Icons.event_available, '/schedules', null,
                  'Equipes da semana'),
            ],
          ),
          const SizedBox(height: 20),
          const AppSectionHeader(title: 'PRÓXIMOS EVENTOS'),
          ...MockData.events.take(3).map((event) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppCard(
                    child: Text(event.title, style: AppTextStyles.bodyLarge)),
              )),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      highlight: true,
      padding: EdgeInsets.zero,
      child: Container(
        constraints: const BoxConstraints(minHeight: 220),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.surfaceElevated,
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: const BoxDecoration(
                color: AppColors.gold,
                borderRadius:
                    BorderRadius.horizontal(left: Radius.circular(12)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const AppBadge(label: 'PRÓXIMO CULTO'),
                        const Spacer(),
                        Text(
                          'DOM • 19H30',
                          style: AppTextStyles.label
                              .copyWith(color: AppColors.goldLight),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Culto da Família',
                          style:
                              AppTextStyles.displayLarge.copyWith(fontSize: 30),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Uma noite de comunhão, palavra e adoração na nave central.',
                          style:
                              AppTextStyles.bodyMedium.copyWith(height: 1.35),
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            AppPrimaryButton(
                              label: 'Ver detalhes',
                              icon: Icons.arrow_forward,
                              onPressed: onTap,
                            ),
                            const AppBadge(
                              label: 'Cantina 18h30',
                              color: AppColors.whiteSecondary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.userName, required this.notifications});

  final String userName;
  final int notifications;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const AllInLogo(size: 34, compact: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Olá, ${userName.split(' ').first}!',
                    style: AppTextStyles.headingMedium),
                const SizedBox(height: 2),
                Text('Seja bem-vindo à nave', style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: 'Notificações',
                onPressed: () => context.go('/notifications'),
                icon: const Icon(Icons.notifications_none),
              ),
              if (notifications > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text('$notifications',
                        style: AppTextStyles.label
                            .copyWith(color: AppColors.black, fontSize: 10)),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 4),
          AppAvatar(name: userName),
        ],
      ),
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid({required this.items});

  final List<_Shortcut> items;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.38,
      children: [
        for (final item in items)
          AppCard(
            onTap: () => context.go(item.route),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(item.icon, color: AppColors.gold),
                    const Spacer(),
                    if (item.badge != null) AppBadge(label: item.badge!),
                  ],
                ),
                const Spacer(),
                Text(item.label, style: AppTextStyles.bodyLarge),
                const SizedBox(height: 4),
                Text(item.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.label),
              ],
            ),
          ),
      ],
    );
  }
}

class _TodayList extends StatelessWidget {
  const _TodayList();

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.restaurant_outlined, 'Cantina aberta', '18h30 • reservas no app'),
      (Icons.music_note_outlined, 'Ensaio do louvor', '17h00 • nave central'),
      (Icons.church_outlined, 'Culto da Família', '19h30 • auditório'),
    ];
    return Column(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppColors.goldDark.withValues(alpha: 0.45)),
                    ),
                    child: Icon(item.$1, color: AppColors.gold, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.$2, style: AppTextStyles.bodyLarge),
                        const SizedBox(height: 3),
                        Text(item.$3, style: AppTextStyles.label),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      highlight: true,
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.play_arrow, color: AppColors.black),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ÚLTIMA MENSAGEM', style: AppTextStyles.label),
                const SizedBox(height: 4),
                Text('Fé que Move Montanhas',
                    style: AppTextStyles.headingMedium),
                Text('Pr. Samuel Andrade • 42 min',
                    style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Shortcut {
  const _Shortcut(this.label, this.icon, this.route, this.badge,
      [this.caption = 'Acessar módulo']);

  final String label;
  final IconData icon;
  final String route;
  final String? badge;
  final String caption;
}
