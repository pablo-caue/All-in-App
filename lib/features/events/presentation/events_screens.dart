import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/providers/app_providers.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    return DefaultTabController(
      length: 3,
      child: AppScaffold(
        title: 'Eventos',
        child: Column(
          children: [
            const TabBar(tabs: [Tab(text: 'Próximos'), Tab(text: 'Calendário'), Tab(text: 'Meus eventos')]),
            const SizedBox(height: 14),
            Expanded(
              child: TabBarView(
                children: [
                  _EventsList(events: events),
                  _CalendarMock(),
                  _EventsList(events: events.where((event) => event.confirmed).toList()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventsList extends ConsumerWidget {
  const _EventsList({required this.events});

  final List<ChurchEvent> events;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (events.isEmpty) return const Center(child: Text('Nenhum evento confirmado ainda.'));
    return ListView.separated(
      itemCount: events.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final event = events[index];
        return AppEventCard(
          event: event,
          onTap: () => context.go('/events/${event.id}'),
          onConfirm: () {
            ref.read(eventsProvider.notifier).confirm(event.id);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Participação confirmada.')));
          },
        );
      },
    );
  }
}

class _CalendarMock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 7,
      crossAxisSpacing: 6,
      mainAxisSpacing: 6,
      children: [
        for (var day = 1; day <= 35; day++)
          AppCard(
            padding: const EdgeInsets.all(6),
            highlight: [17, 24, 31].contains(day),
            child: Center(child: Text('$day')),
          ),
      ],
    );
  }
}

class EventDetailScreen extends ConsumerWidget {
  const EventDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final event = ref.watch(eventsProvider).firstWhere((item) => item.id == id);
    return AppScaffold(
      title: 'Detalhes do evento',
      showBack: true,
      child: ListView(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.church, size: 76, color: AppColors.gold),
          ),
          const SizedBox(height: 20),
          Text(event.title, style: AppTextStyles.displayLarge),
          const SizedBox(height: 8),
          Text(event.description, style: AppTextStyles.bodyLarge),
          const SizedBox(height: AppSpacing.xxl),
          AppCard(child: Text('${event.time} • ${event.place}\n${event.address}\nVagas: ${event.capacity}', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 14),
          AppCard(child: Text('Mapa fictício da nave central', style: AppTextStyles.bodyMedium)),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: event.confirmed ? 'Participação confirmada' : 'Quero participar',
            icon: Icons.check,
            onPressed: event.confirmed
                ? null
                : () {
                    ref.read(eventsProvider.notifier).confirm(event.id);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Participação confirmada.')));
                  },
          ),
          const SizedBox(height: 12),
          AppSecondaryButton(label: 'Compartilhar', icon: Icons.share_outlined, onPressed: () {}),
        ],
      ),
    );
  }
}
