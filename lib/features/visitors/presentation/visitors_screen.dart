import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';

class VisitorsScreen extends StatefulWidget {
  const VisitorsScreen({super.key});

  @override
  State<VisitorsScreen> createState() => _VisitorsScreenState();
}

class _VisitorsScreenState extends State<VisitorsScreen> {
  bool _done = false;
  bool _firstTime = true;

  @override
  Widget build(BuildContext context) {
    if (_done) {
      return AppScaffold(
        title: 'Visitantes',
        child: ListView(
          children: [
            Text('Seja bem-vindo à ALL IN!', style: AppTextStyles.displayLarge),
            const SizedBox(height: 12),
            Text('É uma alegria receber você. Nossa equipe entrará em contato em breve.', style: AppTextStyles.bodyLarge),
            const SizedBox(height: 18),
            AppCard(
              highlight: true,
              child: Container(height: 180, alignment: Alignment.center, child: const Icon(Icons.qr_code_2, size: 130, color: AppColors.gold)),
            ),
          ],
        ),
      );
    }
    return AppScaffold(
      title: 'Cadastro de visitante',
      child: ListView(
        children: [
          const TextField(decoration: InputDecoration(labelText: 'Nome')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'WhatsApp')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'E-mail opcional')),
          SwitchListTile(value: _firstTime, onChanged: (value) => setState(() => _firstTime = value), title: const Text('Primeira vez na igreja')),
          const SizedBox(height: AppSpacing.md),
          AppCard(child: Text('Interesses: receber contato, pequenos grupos, servir, batismo e pedido de oração.', style: AppTextStyles.bodyMedium)),
          const SizedBox(height: 18),
          AppPrimaryButton(label: 'Concluir cadastro', icon: Icons.check, onPressed: () => setState(() => _done = true)),
        ],
      ),
    );
  }
}
