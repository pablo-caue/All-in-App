import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/formatters/app_formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return AppScaffold(
      title: 'Perfil',
      child: ListView(
        children: [
          Row(
            children: [
              AppAvatar(name: user.name, size: 70),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: AppTextStyles.headingLarge),
                    Text(user.email, style: AppTextStyles.bodyMedium),
                    Text(roleLabel(user.role), style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppCard(child: Text('Ministérios: ${user.ministries.join(', ')}\nIgreja: Ministério All In\nTelefone: ${user.phone}', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 16),
          Text('Modo de demonstração', style: AppTextStyles.headingMedium),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SegmentedButton<UserRole>(
              segments: const [
                ButtonSegment(value: UserRole.member, label: Text('Membro')),
                ButtonSegment(value: UserRole.musician, label: Text('Músico')),
                ButtonSegment(value: UserRole.volunteer, label: Text('Voluntário')),
                ButtonSegment(value: UserRole.pastor, label: Text('Pastor')),
              ],
              selected: {user.role == UserRole.volunteer ? UserRole.volunteer : user.role},
              onSelectionChanged: (value) => ref.read(currentUserProvider.notifier).changeDemoRole(value.first),
            ),
          ),
          const SizedBox(height: 16),
          for (final item in ['Notificações', 'Privacidade', 'Alterar senha', 'Ajuda', 'Termos', 'Sair'])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(child: Row(children: [Expanded(child: Text(item, style: AppTextStyles.bodyLarge)), const Icon(Icons.chevron_right)])),
            ),
        ],
      ),
    );
  }
}
