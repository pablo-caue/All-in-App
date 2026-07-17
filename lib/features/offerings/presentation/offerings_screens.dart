import 'package:dotted_border/dotted_border.dart';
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
import '../../../shared/mock/mock_data.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/providers/app_providers.dart';

class OfferingsScreen extends StatelessWidget {
  const OfferingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        title: 'Ofertas',
        child: Column(
          children: [
            const TabBar(tabs: [Tab(text: 'Contribuir'), Tab(text: 'Minha história')]),
            const SizedBox(height: 14),
            Expanded(
              child: TabBarView(
                children: [
                  const _OfferingCategories(),
                  ListView.separated(
                    itemCount: MockData.offerings.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final offering = MockData.offerings[index];
                      return AppCard(
                        child: Row(
                          children: [
                            Expanded(child: Text('${formatDate(offering.date)}\n${categoryLabel(offering.category)}', style: AppTextStyles.bodyLarge)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(formatCurrency(offering.amount), style: AppTextStyles.headingMedium),
                                const SizedBox(height: 6),
                                AppStatusChip(status: offering.status),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfferingCategories extends ConsumerWidget {
  const _OfferingCategories();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const items = [
      (OfferingCategoryType.tithe, Icons.account_balance_wallet_outlined, 'Dízimo', 'Contribuição regular e intencional.'),
      (OfferingCategoryType.offering, Icons.volunteer_activism, 'Oferta', 'Generosidade para a obra local.'),
      (OfferingCategoryType.missions, Icons.public, 'Missões', 'Apoio a projetos missionários.'),
      (OfferingCategoryType.building, Icons.construction, 'Construção', 'Investimento na estrutura da nave.'),
      (OfferingCategoryType.others, Icons.more_horiz, 'Outros', 'Outras finalidades.'),
    ];
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        return AppCard(
          onTap: () {
            ref.read(selectedOfferingCategoryProvider.notifier).state = item.$1;
            context.push('/offerings/new');
          },
          child: Row(
            children: [
              Icon(item.$2, color: AppColors.gold),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.$3, style: AppTextStyles.headingMedium),
                    Text(item.$4, style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        );
      },
    );
  }
}

class OfferingNewScreen extends ConsumerStatefulWidget {
  const OfferingNewScreen({super.key});

  @override
  ConsumerState<OfferingNewScreen> createState() => _OfferingNewScreenState();
}

class _OfferingNewScreenState extends ConsumerState<OfferingNewScreen> {
  final _amount = TextEditingController(text: '100');

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final category = ref.watch(selectedOfferingCategoryProvider) ?? OfferingCategoryType.offering;
    return AppScaffold(
      title: 'Nova contribuição',
      showBack: true,
      child: ListView(
        children: [
          AppCard(child: Text(categoryLabel(category), style: AppTextStyles.headingLarge)),
          const SizedBox(height: 14),
          TextField(controller: _amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Valor')),
          const SizedBox(height: 18),
          AppCard(child: Text('Forma simulada: Pix, QR Code e envio de comprovante.', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: 'Continuar',
            icon: Icons.arrow_forward,
            onPressed: () {
              ref.read(selectedOfferingAmountProvider.notifier).state = double.tryParse(_amount.text.replaceAll(',', '.')) ?? 0;
              context.push('/offerings/payment');
            },
          ),
        ],
      ),
    );
  }
}

class OfferingPaymentScreen extends ConsumerWidget {
  const OfferingPaymentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(selectedOfferingCategoryProvider) ?? OfferingCategoryType.offering;
    final amount = ref.watch(selectedOfferingAmountProvider);
    return AppScaffold(
      title: 'Pagamento Pix',
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            highlight: true,
            child: Column(
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(border: Border.all(color: AppColors.gold), color: AppColors.white),
                  child: const Icon(Icons.qr_code_2, color: AppColors.black, size: 120),
                ),
                const SizedBox(height: 18),
                Text(formatCurrency(amount), style: AppTextStyles.displayLarge),
                Text(categoryLabel(category), style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(child: SelectableText('pix@allinministerio.com.br', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 18),
          AppPrimaryButton(label: 'Já realizei o pagamento', icon: Icons.check, onPressed: () => context.push('/offerings/receipt')),
          const SizedBox(height: 12),
          AppSecondaryButton(label: 'Enviar comprovante', icon: Icons.upload_file, onPressed: () => context.push('/offerings/receipt')),
        ],
      ),
    );
  }
}

class OfferingReceiptScreen extends StatefulWidget {
  const OfferingReceiptScreen({super.key});

  @override
  State<OfferingReceiptScreen> createState() => _OfferingReceiptScreenState();
}

class _OfferingReceiptScreenState extends State<OfferingReceiptScreen> {
  bool _selected = false;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Comprovante',
      showBack: true,
      child: ListView(
        children: [
          DottedBorder(
            color: AppColors.goldDark,
            radius: const Radius.circular(12),
            borderType: BorderType.RRect,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                children: [
                  Icon(_selected ? Icons.image : Icons.upload_file, size: 54, color: AppColors.gold),
                  const SizedBox(height: 10),
                  Text(_selected ? 'comprovante.jpg' : 'Selecionar imagem da galeria', style: AppTextStyles.bodyLarge),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          AppSecondaryButton(label: 'Selecionar imagem', icon: Icons.photo_library_outlined, onPressed: () => setState(() => _selected = true)),
          const SizedBox(height: 14),
          const TextField(maxLines: 3, decoration: InputDecoration(labelText: 'Observação')),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: 'Enviar',
            icon: Icons.send,
            onPressed: _selected
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comprovante enviado para análise.')));
                    context.go('/offerings');
                  }
                : null,
          ),
        ],
      ),
    );
  }
}
