import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class PrayersScreen extends ConsumerWidget {
  const PrayersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prayers = ref.watch(prayersProvider);
    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        title: 'Pedidos de oração',
        actions: [IconButton(onPressed: () => context.push('/prayers/new'), icon: const Icon(Icons.add))],
        child: Column(
          children: [
            AppCard(child: Text('${prayers.length} pedidos acompanhados pela igreja.', style: AppTextStyles.bodyLarge)),
            const SizedBox(height: 12),
            const TabBar(tabs: [Tab(text: 'Meus pedidos'), Tab(text: 'Comunidade')]),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: [
                  _PrayerList(items: prayers),
                  _PrayerList(items: prayers.where((item) => item.visibility == PrayerVisibility.community).toList()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerList extends StatelessWidget {
  const _PrayerList({required this.items});

  final List<PrayerRequest> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final prayer = items[index];
        return AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(prayer.title, style: AppTextStyles.headingMedium),
              const SizedBox(height: 8),
              Text(prayer.description, style: AppTextStyles.bodyMedium),
              const SizedBox(height: 10),
              AppStatusChip(status: prayer.status),
            ],
          ),
        );
      },
    );
  }
}

class NewPrayerScreen extends ConsumerStatefulWidget {
  const NewPrayerScreen({super.key});

  @override
  ConsumerState<NewPrayerScreen> createState() => _NewPrayerScreenState();
}

class _NewPrayerScreenState extends ConsumerState<NewPrayerScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  PrayerVisibility _visibility = PrayerVisibility.pastoralTeam;
  bool _anonymous = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Novo pedido',
      showBack: true,
      child: ListView(
        children: [
          TextField(controller: _title, decoration: const InputDecoration(labelText: 'Título opcional')),
          const SizedBox(height: 12),
          TextField(controller: _description, maxLines: 5, decoration: const InputDecoration(labelText: 'Descrição')),
          const SizedBox(height: 12),
          SegmentedButton<PrayerVisibility>(
            segments: const [
              ButtonSegment(value: PrayerVisibility.pastoralTeam, label: Text('Equipe pastoral')),
              ButtonSegment(value: PrayerVisibility.community, label: Text('Comunidade')),
            ],
            selected: {_visibility},
            onSelectionChanged: (value) => setState(() => _visibility = value.first),
          ),
          SwitchListTile(value: _anonymous, onChanged: (value) => setState(() => _anonymous = value), title: const Text('Envio anônimo')),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: 'Enviar pedido',
            icon: Icons.favorite,
            onPressed: () {
              ref.read(prayersProvider.notifier).add(_title.text, _description.text, _visibility, _anonymous);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Seu pedido foi recebido.')));
              context.go('/prayers');
            },
          ),
        ],
      ),
    );
  }
}
