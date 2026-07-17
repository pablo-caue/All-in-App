import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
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
          const SizedBox(height: 18),
          _HeroCard(onTap: () => context.pushNamed('latest-live')),
          const SizedBox(height: 26),
          const _AgendaCarousel(),
          const SizedBox(height: 26),
          const _ShortcutGrid(
            items: [
              _Shortcut('Avisos', Icons.campaign_outlined, '/notices', '5',
                  'Comunicados da igreja'),
              _Shortcut('Cantina', Icons.restaurant_outlined, '/canteen', null,
                  'Reservas para hoje'),
              _Shortcut('Escalas', Icons.event_available, '/schedules', '1',
                  'Confirme sua presença'),
              _Shortcut('Ofertas', Icons.volunteer_activism, '/offerings', null,
                  'Pix e histórico',
                  primary: true),
              _Shortcut('Pedidos de oração', Icons.favorite_border, '/prayers',
                  null, 'Compartilhe com cuidado',
                  primary: true),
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
                  onTap: () => context.push('/events/${event.id}'),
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
                  '/repertoire', '5', 'Tom, BPM e ordem',
                  primary: true),
              _Shortcut('Minha escala', Icons.event_available, '/schedules',
                  null, 'Domingo às 19h30',
                  primary: true),
              _Shortcut('Equipe', Icons.groups_outlined, '/teams', null,
                  'Louvor e técnica',
                  primary: true),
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
                  'Novos contatos',
                  primary: true),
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
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 720),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          return Transform.translate(
            offset: Offset(0, 18 * (1 - value)),
            child: Opacity(opacity: value, child: child),
          );
        },
        child: Container(
          height: 318,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x2617130E),
                blurRadius: 34,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: Stack(
            children: [
              const Positioned.fill(
                child: _HeroVideoBackground(),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.black.withValues(alpha: 0.08),
                        AppColors.black.withValues(alpha: 0.16),
                        AppColors.black.withValues(alpha: 0.78),
                      ],
                      stops: const [0, 0.48, 1],
                    ),
                  ),
                ),
              ),
              const Positioned(
                left: 18,
                top: 18,
                child: _GlassPill(
                  icon: Icons.play_arrow_rounded,
                  label: 'Último culto',
                  color: AppColors.cream,
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        _MetaPill(
                          icon: Icons.calendar_today_rounded,
                          label: '12 de julho de 2026',
                        ),
                        SizedBox(width: 8),
                        _MetaPill(
                          icon: Icons.schedule_rounded,
                          label: '2h30',
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: Text(
                        'Estou aprendendo a confiar',
                        style: AppTextStyles.displayLarge.copyWith(
                          color: AppColors.cream,
                          fontSize: 38,
                          height: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.cream,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.arrow_forward,
                              color: AppColors.ink),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Assistir agora',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.cream,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroVideoBackground extends StatefulWidget {
  const _HeroVideoBackground();

  @override
  State<_HeroVideoBackground> createState() => _HeroVideoBackgroundState();
}

class _HeroVideoBackgroundState extends State<_HeroVideoBackground> {
  VideoPlayerController? _controller;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _setupVideo();
  }

  Future<void> _setupVideo() async {
    final controller = VideoPlayerController.asset(
      'assets/videos/last_service.mp4',
    );
    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();
      if (mounted) {
        setState(() => _ready = true);
      }
    } catch (_) {
      await controller.dispose();
      if (mounted) {
        setState(() {
          _controller = null;
          _ready = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (!_ready || controller == null) {
      return Image.asset(
        'assets/images/last_service.webp',
        fit: BoxFit.cover,
      );
    }

    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: controller.value.size.width,
        height: controller.value.size.height,
        child: VideoPlayer(controller),
      ),
    );
  }
}

class _AgendaCarousel extends StatelessWidget {
  const _AgendaCarousel();

  @override
  Widget build(BuildContext context) {
    final agendas = MockData.events.take(4).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'PRÓXIMAS AGENDAS',
          action: 'Ver agenda',
          onAction: () => context.go('/events'),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            itemCount: agendas.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final event = agendas[index];
              return SizedBox(
                width: 236,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  onTap: () => context.push('/events/${event.id}'),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: _agendaColors(index),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: -42,
                          top: 20,
                          child: Container(
                            width: 116,
                            height: 116,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.cream.withValues(alpha: 0.20),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          top: 18,
                          child: AppBadge(
                            label: event.time,
                            color: AppColors.cream,
                          ),
                        ),
                        Positioned(
                          left: 18,
                          right: 18,
                          bottom: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                event.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.headingMedium.copyWith(
                                  color: AppColors.cream,
                                  fontSize: 22,
                                  height: 1.05,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 16,
                                    color:
                                        AppColors.cream.withValues(alpha: 0.78),
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      event.place,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.label.copyWith(
                                        color: AppColors.cream.withValues(
                                          alpha: 0.82,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Color> _agendaColors(int index) {
    const palettes = [
      [Color(0xFF47312A), Color(0xFFB77855), Color(0xFFE2AE49)],
      [Color(0xFF24382E), Color(0xFF7A8E77), Color(0xFFE8DED0)],
      [Color(0xFF1F2A44), Color(0xFF586A93), Color(0xFFF0C46B)],
      [Color(0xFF3B2535), Color(0xFF9E6D7B), Color(0xFFFFFCF6)],
    ];
    return palettes[index % palettes.length];
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.label.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.34),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: AppColors.cream.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.cream),
          const SizedBox(width: 5),
          Text(
            label,
            style: AppTextStyles.label.copyWith(
              color: AppColors.cream,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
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
    final colors = context.palette;
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: Row(
          children: [
            AppAvatar(name: userName, size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Olá, ${userName.split(' ').first}!',
                    style: AppTextStyles.headingLarge.copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 4),
                  Text('Seja bem-vindo à nave',
                      style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  tooltip: 'Notificações',
                  onPressed: () => context.push('/notifications'),
                  icon:
                      Icon(Icons.notifications_none, color: colors.textPrimary),
                ),
                if (notifications > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: colors.gold,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text('$notifications',
                          style: AppTextStyles.label
                              .copyWith(color: AppColors.black, fontSize: 10)),
                    ),
                  ),
              ],
            ),
            IconButton(
              tooltip: 'Configurações',
              onPressed: () => context.push('/profile'),
              icon: Icon(Icons.menu_rounded, color: colors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid({required this.items});

  final List<_Shortcut> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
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
            onTap: () => item.primary
                ? context.go(item.route)
                : context.push(item.route),
            child: Stack(
              children: [
                Positioned(
                  right: -18,
                  top: -20,
                  child: Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.gold.withValues(alpha: 0.07),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: colors.gold.withValues(alpha: 0.13),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(item.icon, color: colors.goldDark),
                        ),
                        const Spacer(),
                        if (item.badge != null) AppBadge(label: item.badge!),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      item.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.label,
                    ),
                  ],
                ),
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
    final colors = context.palette;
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
                      color: colors.gold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: colors.goldDark.withValues(alpha: 0.45)),
                    ),
                    child: Icon(item.$1, color: colors.gold, size: 20),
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
    final colors = context.palette;
    return AppCard(
      highlight: true,
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: colors.gold,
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
  const _Shortcut(
    this.label,
    this.icon,
    this.route,
    this.badge,
    this.caption, {
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final String route;
  final String? badge;
  final String caption;
  final bool primary;
}
