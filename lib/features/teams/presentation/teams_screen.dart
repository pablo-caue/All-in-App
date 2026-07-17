import 'package:flutter/material.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../shared/mock/mock_data.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Minhas Equipes',
      child: ListView.separated(
        itemCount: MockData.teams.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final team = MockData.teams[index];
          return AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(team.name, style: AppTextStyles.headingMedium),
                const SizedBox(height: 6),
                Text('Líder: ${team.leader} • ${team.members} integrantes', style: AppTextStyles.bodyMedium),
                Text('Próximo compromisso: ${team.nextCommitment}', style: AppTextStyles.bodyMedium),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    AppSecondaryButton(label: 'Falar com líder', icon: Icons.chat_bubble_outline, onPressed: () {}),
                    AppPrimaryButton(label: 'Disponibilidade', icon: Icons.event_available, onPressed: () {}),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
