import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class SchedulesScreen extends ConsumerWidget {
  const SchedulesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schedule = ref.watch(scheduleProvider);
    return AppScaffold(
      title: 'Escala da Semana',
      child: ListView(
        children: [
          Text('12 a 18 de maio', style: AppTextStyles.bodyMedium),
          Text('Domingo, 18 de maio • 19h30', style: AppTextStyles.headingLarge),
          const SizedBox(height: 18),
          for (final member in schedule)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text('${member.role}: ${member.name}', style: AppTextStyles.headingMedium)),
                        AppStatusChip(status: member.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Chegada: ${member.time}', style: AppTextStyles.bodyMedium),
                    if (member.name == 'Lucas Martins') ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          AppSecondaryButton(label: 'Confirmar', icon: Icons.check, onPressed: () => _update(context, ref, ScheduleStatus.confirmed)),
                          AppSecondaryButton(label: 'Não posso', icon: Icons.close, onPressed: () => _update(context, ref, ScheduleStatus.unavailable)),
                          AppSecondaryButton(label: 'Substituição', icon: Icons.swap_horiz, onPressed: () => _showSubstitution(context, ref)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          AppCard(child: Text('Histórico: últimos cultos confirmados em abril e maio.', style: AppTextStyles.bodyMedium)),
        ],
      ),
    );
  }

  void _update(BuildContext context, WidgetRef ref, ScheduleStatus status) {
    ref.read(scheduleProvider.notifier).updateMember('Lucas Martins', status);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Escala atualizada.')));
  }

  void _showSubstitution(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Solicitar substituição', style: AppTextStyles.headingMedium),
            const SizedBox(height: 12),
            const TextField(maxLines: 3, decoration: InputDecoration(labelText: 'Motivo')),
            const SizedBox(height: 12),
            AppPrimaryButton(
              label: 'Enviar solicitação',
              icon: Icons.send,
              onPressed: () {
                ref.read(scheduleProvider.notifier).updateMember('Lucas Martins', ScheduleStatus.substitutionRequested);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Solicitação enviada.')));
              },
            ),
          ],
        ),
      ),
    );
  }
}
